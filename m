From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexosip: 4.1.0 -> 5.2.0
Date: Thu, 21 Jan 2021 00:02:24 +0000
Message-ID: <110231.rc561404310@nixpkgs.nixlore.dev>
In-Reply-To: <110231.patch.fdafac8b00c8@nixpkgs.nixlore.dev>
References: <110231@nixpkgs.nixlore.dev> <110231.patch.fdafac8b00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110231#discussion_r561404310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exosip/default.nix b/pkgs/development/libraries/exosip/default.nix
> @@ -2,23 +2,16 @@
> [...]
> -  patches = [
> -    (fetchpatch {
> -      url = "https://sources.debian.net/data/main/libe/libexosip2/4.1.0-2.1/debian/patches/openssl110.patch";
> -      sha256 = "01q2dax7pwh197mn18r22y38mrsky85mvs9vbkn9fpcilrdayal6";
> -    })
> -  ];
> -
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
