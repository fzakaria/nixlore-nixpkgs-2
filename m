From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 17:49:32 +0000
Message-ID: <181821.rc922874956@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.131c23a18089@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.131c23a18089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922874956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, meson, ninja, python3Packages }:
>  
>  stdenv.mkDerivation rec {
> -  version = "unstable-2019-10-09";
> +  version = "unstable-2022-02-19";
>    pname = "boxfort";

```suggestion
  pname = "boxfort";
  version = "0.1.4";
```
