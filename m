From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Sun, 09 May 2021 21:27:05 +0000
Message-ID: <121373.rc628945701@nixpkgs.nixlore.dev>
In-Reply-To: <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r628945701
X-GitHub-Login: dotlambda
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

That's not a tag. I wonder how GitHub can find that revision. You should call the version `unstable-2021-05-01`.
