From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfc: 1.7.1 -> 1.8.0
Date: Wed, 18 Aug 2021 19:29:18 +0000
Message-ID: <133805.rc691544024@nixpkgs.nixlore.dev>
In-Reply-To: <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
References: <133805@nixpkgs.nixlore.dev> <133805.patch.02b012bbec19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133805#discussion_r691544024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfc/default.nix b/pkgs/development/libraries/libnfc/default.nix
> @@ -1,12 +1,14 @@
> [...]
> +let
> +  version = "1.8.0";
> +in
>  stdenv.mkDerivation {
> -  pname = "libnfc";
> -  version = "1.7.1";
> +  inherit version;
> +  pname = "libnfc"

```suggestion
  pname = "libnfc";
  inherit version;
```
