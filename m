From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apng2gif, gif2apng, apngopt: init
Date: Sun, 09 Apr 2023 00:05:00 +0000
Message-ID: <223931.rc1161172333@nixpkgs.nixlore.dev>
In-Reply-To: <223931.rc1159118959@nixpkgs.nixlore.dev>
References: <223931@nixpkgs.nixlore.dev> <223931.rc1159118959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223931#discussion_r1161172333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gif2apng/default.nix b/pkgs/tools/graphics/gif2apng/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    url = "mirror://sourceforge/gif2apng/gif2apng-${version}-src.zip";
> +    stripRoot = false;
> +    hash = "sha256-rt1Vp4hjeFAVWJOU04BdU2YvBwECe9Q1c7EpNpIN+uE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/g/gif2apng/1.9%2Bsrconly-3%2Bdeb11u1/debian/patches/10-7z.patch";

Those are only the versions that are in some current release series. See https://github.com/NixOS/nixpkgs/commit/fb7c2cdb519dcffb3cd3b29b8179a306afaecd74 and https://github.com/NixOS/nixpkgs/blob/2341c80301d63eecb06f41b69b3cd1bee2f243b9/pkgs/development/libraries/libconfuse/default.nix#L25
