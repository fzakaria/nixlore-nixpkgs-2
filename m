From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libint: 2.6.0 -> 2.7.1
Date: Mon, 25 Oct 2021 11:03:12 +0000
Message-ID: <142835.rc735489815@nixpkgs.nixlore.dev>
In-Reply-To: <142835.patch.f808a2f58096@nixpkgs.nixlore.dev>
References: <142835@nixpkgs.nixlore.dev> <142835.patch.f808a2f58096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142835#discussion_r735489815
X-GitHub-Login: markuskowa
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

What was the maximum angular momentum with the previous settings? Should have been at least L=4?
