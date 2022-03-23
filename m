From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dns-root-data: replace name with pname&version
Date: Wed, 23 Mar 2022 01:47:06 +0000
Message-ID: <165271.rc832767156@nixpkgs.nixlore.dev>
In-Reply-To: <165271.patch.e6ab13f00595@nixpkgs.nixlore.dev>
References: <165271@nixpkgs.nixlore.dev> <165271.patch.e6ab13f00595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165271#discussion_r832767156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/dns-root-data/default.nix b/pkgs/data/misc/dns-root-data/default.nix
> @@ -19,7 +19,8 @@ let
>  in
>  
>  stdenv.mkDerivation {
> -  name = "dns-root-data-2019-01-11";
> +  pname = "dns-root-data";
> +  version = "unstable-2019-01-11";

That date seems to be wrong.

```suggestion
  version = "2017-10-24";
```
According to the links that is the date and I would just use that without unstable.

https://gitlab.nic.cz/knot/knot-resolver/raw/cc5e14a264912/etc/root.hints
https://github.com/CZ-NIC/knot-resolver/blob/master/etc/root.hints
