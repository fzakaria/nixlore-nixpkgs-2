From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex: unstable-2020-06-19 -> unstable-2020-10-09
Date: Fri, 27 Nov 2020 01:31:11 +0000
Message-ID: <97657.rc531308895@nixpkgs.nixlore.dev>
In-Reply-To: <97657.patch.81d749f53b0a@nixpkgs.nixlore.dev>
References: <97657@nixpkgs.nixlore.dev> <97657.patch.81d749f53b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97657#discussion_r531308895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -25,14 +25,14 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "sm64ex";
> -  version = "unstable-2020-06-19";
> +  pname = "sm64ex-unstable";
> +  version = "2020-10-09";

```suggestion
  pname = "sm64ex";
  version = "unstable-2020-10-09";
```
