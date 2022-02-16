From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus_sasl: 2.1.27 -> 2.1.28
Date: Wed, 16 Feb 2022 16:16:59 +0000
Message-ID: <158075.rc808183599@nixpkgs.nixlore.dev>
In-Reply-To: <158075.patch.aa0a705e0101@nixpkgs.nixlore.dev>
References: <158075@nixpkgs.nixlore.dev> <158075.patch.aa0a705e0101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158075#discussion_r808183599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -34,6 +34,11 @@ stdenv.mkDerivation rec {
>        url = "https://sources.debian.org/data/main/c/cyrus-sasl2/2.1.27+dfsg-1+deb10u1/debian/patches/0021-CVE-2019-19906.patch";
>        sha256 = "1n4c5wg7l9j8rlbvx8i605j5d39xmj5wm618k8acxl4fmglcmfls";
>      })
> +    (fetchpatch { # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1003355

```suggestion
    # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1003355
    (fetchpatch {
```
