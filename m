From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: 2.84 -> 2.85
Date: Sat, 24 Apr 2021 04:12:13 +0000
Message-ID: <120330.rc619582551@nixpkgs.nixlore.dev>
In-Reply-To: <120330.patch.380bb617c06c@nixpkgs.nixlore.dev>
References: <120330@nixpkgs.nixlore.dev> <120330.patch.380bb617c06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120330#discussion_r619582551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -13,11 +13,11 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "dnsmasq";
> -  version = "2.84";
> +  version = "2.85";
>  
>    src = fetchurl {
>      url = "http://www.thekelleys.org.uk/dnsmasq/${pname}-${version}.tar.xz";

```suggestion
    url = "https://www.thekelleys.org.uk/dnsmasq/${pname}-${version}.tar.xz";
```
