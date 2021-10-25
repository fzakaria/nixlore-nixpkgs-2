From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.6.0 -> 2.7.1
Date: Mon, 25 Oct 2021 12:06:06 +0000
Message-ID: <142835.rc735532647@nixpkgs.nixlore.dev>
In-Reply-To: <142835.rc735489815@nixpkgs.nixlore.dev>
References: <142835@nixpkgs.nixlore.dev> <142835.rc735489815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142835#discussion_r735532647
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -46,7 +47,7 @@ let
>        "--enable-eri=2"
>        "--enable-eri3=2"
>        "--enable-eri2=2"
> -      "--with-eri-max-am=7,5,4"
> +      "--with-eri-max-am=3"

Was 7,5,4. Was a leftover from my test builds and is changed back to the original now.
