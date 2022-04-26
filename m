From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic_prebuilt: add x86_64 support
Date: Tue, 26 Apr 2022 06:18:37 +0000
Message-ID: <168585.rc858317499@nixpkgs.nixlore.dev>
In-Reply-To: <168585.patch.1f399bac821f@nixpkgs.nixlore.dev>
References: <168585@nixpkgs.nixlore.dev> <168585.patch.1f399bac821f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168585#discussion_r858317499
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bionic-prebuilt/default.nix b/pkgs/os-specific/linux/bionic-prebuilt/default.nix
> @@ -39,7 +60,7 @@ let
>  
>  in
>  stdenvNoCC.mkDerivation rec {
> -  pname = "bionic-prebuilt";
> +  name = "${stdenv.targetPlatform.system}-bionic-prebuilt-ndk-release-r23";

Please use pname here and keep the version out.
