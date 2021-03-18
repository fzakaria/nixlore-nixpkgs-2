From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunwait: init at 20201026
Date: Thu, 18 Mar 2021 20:58:05 +0000
Message-ID: <116762.rc597237519@nixpkgs.nixlore.dev>
In-Reply-To: <116762.patch.7b84d5dae27b@nixpkgs.nixlore.dev>
References: <116762@nixpkgs.nixlore.dev> <116762.patch.7b84d5dae27b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116762#discussion_r597237519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +let
> +  pname = "sunwait";
> +  version = "2020-10-26";
> +in stdenv.mkDerivation {
> +  inherit pname version;

```suggestion
stdenv.mkDerivation rec {
  pname = "sunwait";
  version = "2020-10-26";
```
