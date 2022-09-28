From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix 404'd patch url
Date: Wed, 28 Sep 2022 18:36:07 +0000
Message-ID: <193373.rc982742876@nixpkgs.nixlore.dev>
In-Reply-To: <193373.patch.cb6fa331a58f@nixpkgs.nixlore.dev>
References: <193373@nixpkgs.nixlore.dev> <193373.patch.cb6fa331a58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193373#discussion_r982742876
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
>        sha256 = "1jvs7dkdqs97qnsqc6hk088alhv8j4c638k65dbib9chh40jd7pf";
>      })
>      (fetchurl {
> -      url = "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch";
> +      urls = [
> +        # original link (dead):
> +        "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch"

I think this might as well be a comment if it always 404's anyway?
