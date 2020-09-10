From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: fix overwriting of tls settings in config
Date: Thu, 10 Sep 2020 06:56:02 +0000
Message-ID: <97618.c690030688@nixpkgs.nixlore.dev>
In-Reply-To: <97618@nixpkgs.nixlore.dev>
References: <97618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97618#issuecomment-690030688
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that the large  jq command from https://github.com/NixOS/nixpkgs/pull/97217#issuecomment-689647988 *does* fix it as well.

I'm very interested in what about nix-generated JSON causes it to lose the context though, that seems like a bug? Or at least, it seems rather problematic.
