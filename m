From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] re2: 20201001 -> 20210401
Date: Mon, 19 Apr 2021 00:28:23 +0000
Message-ID: <119742.rc615483040@nixpkgs.nixlore.dev>
In-Reply-To: <119742.patch.64e14c5e4e0c@nixpkgs.nixlore.dev>
References: <119742@nixpkgs.nixlore.dev> <119742.patch.64e14c5e4e0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119742#discussion_r615483040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -1,14 +1,18 @@
> [...]
> +let
> +  rev = "2021-04-01";
> +in
> +
>  stdenv.mkDerivation {
>    pname = "re2";
> -  version = "20201001";
> +  version = builtins.replaceStrings [ "-" ] [ "" ] rev;

```suggestion
  version = "2021-04-01";
```
