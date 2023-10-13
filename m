From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luaPackages: add some lua packages
Date: Fri, 13 Oct 2023 10:40:43 +0000
Message-ID: <260759.rc1358094920@nixpkgs.nixlore.dev>
In-Reply-To: <260759.patch.3425b6cee65a@nixpkgs.nixlore.dev>
References: <260759@nixpkgs.nixlore.dev> <260759.patch.3425b6cee65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260759#discussion_r1358094920
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/toml-edit/default.nix b/pkgs/development/lua-modules/toml-edit/default.nix
> @@ -0,0 +1,54 @@
> +{ lib

I would prefer if the overrides could be in pkgs/development/lua-modules/overrides.nix. This way the src keeps getting updated in generated.nix. Was there any difficulty doing so ?
