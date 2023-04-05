From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apng2gif, gif2apng, apngopt: init
Date: Wed, 05 Apr 2023 23:22:50 +0000
Message-ID: <223931.rc1159118959@nixpkgs.nixlore.dev>
In-Reply-To: <223931.patch.0c77de452ccc@nixpkgs.nixlore.dev>
References: <223931@nixpkgs.nixlore.dev> <223931.patch.0c77de452ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223931#discussion_r1159118959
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

I think those links are not save to use because they disappear when new versions are released
