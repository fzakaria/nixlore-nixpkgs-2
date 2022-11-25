From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 13:50:03 +0000
Message-ID: <202015.rc1032472735@nixpkgs.nixlore.dev>
In-Reply-To: <202015.rc1032142686@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.rc1032142686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032472735
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -43,12 +51,23 @@ in gcc11Stdenv.mkDerivation {
>    ];
>  
>    cmakeFlags = [
> -    "-DSERENITY_SOURCE_DIR=${serenity}"
> +    "-DSERENITY_SOURCE_DIR=${builtins.elemAt srcs 1}"

This was reverted earlier this morning. Thanks anyway!
