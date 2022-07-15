From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cpm: init at 0.35.1
Date: Fri, 15 Jul 2022 14:34:30 +0000
Message-ID: <181551.rc922228059@nixpkgs.nixlore.dev>
In-Reply-To: <181551.patch.dc968bc7c3a5@nixpkgs.nixlore.dev>
References: <181551@nixpkgs.nixlore.dev> <181551.patch.dc968bc7c3a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181551#discussion_r922228059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cpm/default.nix b/pkgs/development/tools/cpm/default.nix
> @@ -0,0 +1,39 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
if we don't compile things we don't need the compilers
