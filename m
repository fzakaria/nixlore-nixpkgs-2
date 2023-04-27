From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Thu, 27 Apr 2023 10:06:35 +0000
Message-ID: <227560.rc1178930913@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1178806434@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1178806434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1178930913
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -50,6 +50,7 @@ rec {
>          else if final.isFreeBSD             then "fblibc"
>          else if final.isNetBSD              then "nblibc"
>          else if final.isAvr                 then "avrlibc"
> +        else if final.isLoongArch64         then "loongarch"

It looks like a change when I was debugging... I checked, and `loongarch` seems using `glibc`, but I couldn't build it locally, just commit and look. (BC merge and other issue)
