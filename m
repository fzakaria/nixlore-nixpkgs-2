From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spirv-headers: 1.5.3 -> 2020-01-27
Date: Wed, 03 Mar 2021 19:56:47 +0000
Message-ID: <114366.rc586735534@nixpkgs.nixlore.dev>
In-Reply-To: <114366.patch.9e9062b54c2b@nixpkgs.nixlore.dev>
References: <114366@nixpkgs.nixlore.dev> <114366.patch.9e9062b54c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114366#discussion_r586735534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spirv-headers/default.nix b/pkgs/development/libraries/spirv-headers/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "spirv-headers";
> -  version = "1.5.3";
> +  version = "2020-01-27";

```suggestion
  version = "unstable-2020-01-27";
```
