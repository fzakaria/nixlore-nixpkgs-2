From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: cleanup of "inherit version;"
Date: Thu, 15 Jul 2021 19:31:36 +0000
Message-ID: <130196.rc670750217@nixpkgs.nixlore.dev>
In-Reply-To: <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
References: <130196@nixpkgs.nixlore.dev> <130196.patch.1e9baed56b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130196#discussion_r670750217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/twilight/default.nix b/pkgs/tools/graphics/twilight/default.nix
> @@ -1,11 +1,9 @@
> [...]
>  
> -let
> -  version = "2018-04-19";
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "twilight";
> -  inherit version;
> +  version = "2018-04-19";

```suggestion
  version = "unstable-2018-04-19";
```
