From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_pythonPackages:_Add_aliases_=F0=9F=8E=89?=
Date: Fri, 19 Mar 2021 18:24:07 +0000
Message-ID: <116367.rc597891588@nixpkgs.nixlore.dev>
In-Reply-To: <116367.rc597363167@nixpkgs.nixlore.dev>
References: <116367@nixpkgs.nixlore.dev> <116367.rc597363167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116367#discussion_r597891588
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -69,12 +69,13 @@ with pkgs;
>                recursivePthLoader
>              ;
>            };
> +          aliases = self: super: lib.optionalAttrs (config.allowAliases or true) (import ../../../top-level/python-aliases.nix lib super) { };

that's possible as well, was just giving a rough indication that it was failing.
