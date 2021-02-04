From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/venus: drop module since quite old and gets no updates
Date: Thu, 04 Feb 2021 00:21:02 +0000
Message-ID: <111714.c772922224@nixpkgs.nixlore.dev>
In-Reply-To: <111714@nixpkgs.nixlore.dev>
References: <111714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111714#issuecomment-772922224
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than an alias, it would go inside `nixos/modules/rename.nix` and be a `mkRemovedOptionModule`.

EDIT: Just realized Sandro was talking about a package alias (I was focused on the `module` from the title). Derp.
