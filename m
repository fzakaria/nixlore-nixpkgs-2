From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iputils: 20211215 -> 20221126
Date: Thu, 12 Jan 2023 12:15:17 +0000
Message-ID: <209264.rc1068051857@nixpkgs.nixlore.dev>
In-Reply-To: <209264.rc1067566897@nixpkgs.nixlore.dev>
References: <209264@nixpkgs.nixlore.dev> <209264.rc1067566897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209264#discussion_r1068051857
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iputils/default.nix b/pkgs/os-specific/linux/iputils/default.nix
> @@ -65,23 +66,19 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> -    description = "A set of small useful utilities for Linux networking";
>      inherit (src.meta) homepage;

@SuperSandro2000 Fixed, thanks for the review.
