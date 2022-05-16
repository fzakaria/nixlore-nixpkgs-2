From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: add overwriteWebroot option
Date: Mon, 16 May 2022 16:01:20 +0000
Message-ID: <140898.c1127852785@nixpkgs.nixlore.dev>
In-Reply-To: <140898@nixpkgs.nixlore.dev>
References: <140898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140898#issuecomment-1127852785
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Finally, when setting `overwriteWebroot` to a value without an initial slash (e.g., `nextcloud`), I get a weird error `mkdir: missing operand`. Should we perform some sanity checks on this configuration option such as checking for an initial slash? (Or at least point at the slash in the documentation?)

I just added the sanity check for the `overwriteWebroot` option
