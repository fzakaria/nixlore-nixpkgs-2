From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Thu, 13 May 2021 16:01:01 +0000
Message-ID: <121373.rc631921361@nixpkgs.nixlore.dev>
In-Reply-To: <121373.rc628945701@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.rc628945701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r631921361
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -16,18 +16,18 @@ let
>    };
>  in mkDerivation rec {
>    pname = "golden-cheetah";
> -  version = "3.5";
> +  version = "3.5-DEV1804-1240-gc9e01353a";

It's kind of a tag (from git-describe man page)
`Otherwise, it suffixes the tag name with the number of additional commits on top of the tagged object and the abbreviated object name of the most recent commit. The result is a "human-readable" object name which can also be used to identify the commit to other git commands.`
