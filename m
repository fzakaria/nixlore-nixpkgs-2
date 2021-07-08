From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Thu, 08 Jul 2021 11:27:57 +0000
Message-ID: <121373.rc666107219@nixpkgs.nixlore.dev>
In-Reply-To: <121373.rc666061632@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.rc666061632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r666107219
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -16,18 +16,18 @@ let
>    };
>  in mkDerivation rec {
>    pname = "golden-cheetah";
> -  version = "3.5";
> +  version = "unstable-2021-05-01";

No, the latest tag is `3.6-DEV2106`, as written in https://github.com/NixOS/nixpkgs/pull/121373#issuecomment-876293264.
