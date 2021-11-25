From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.9.4 -> 0.10.0
Date: Thu, 25 Nov 2021 10:55:19 +0000
Message-ID: <147176.rc756782529@nixpkgs.nixlore.dev>
In-Reply-To: <147176.patch.01a19ba42f8d@nixpkgs.nixlore.dev>
References: <147176@nixpkgs.nixlore.dev> <147176.patch.01a19ba42f8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147176#discussion_r756782529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -40,17 +40,17 @@ let
>  in
>  rustPlatform.buildRustPackage rec {
>    pname = "materialize";
> -  version = "0.9.4";
> -  rev = "29d003cae5e9d46f8b11b2102ff0b9abf6608c2f";
> +  version = "0.10.0";
> +  rev = "c14633f59e842fbdd62c7239ffd8c2a16704386e";

```suggestion
  MZ_DEV_BUILD_SHA = "c14633f59e842fbdd62c7239ffd8c2a16704386e";
```
We could do that to make it obvious where rev is used.
