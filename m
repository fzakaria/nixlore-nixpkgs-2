From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:48:37 +0000
Message-ID: <108366.rc607377917@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.5dc8a294995f@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.5dc8a294995f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607377917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/properties-cpp/default.nix b/pkgs/development/libraries/properties-cpp/default.nix
> @@ -1,30 +1,24 @@
> [...]
> +, cmake, cmake-extras
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "properties-cpp";
> -  version = "0.0.1";
> +  pname = "properties-cpp-unstable";
> +  version = "2014-07-30";

```suggestion
  version = "unstable-2014-07-30";
```
