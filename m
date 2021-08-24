From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-server: init code-server-module
Date: Tue, 24 Aug 2021 21:57:41 +0000
Message-ID: <135601.rc695245328@nixpkgs.nixlore.dev>
In-Reply-To: <135601.r737727786@nixpkgs.nixlore.dev>
References: <135601@nixpkgs.nixlore.dev> <135601.r737727786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135601#discussion_r695245328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server-bin/default.nix b/pkgs/servers/code-server-bin/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  stdenv = pkgs.stdenv;
> +  lib = pkgs.lib;
> +  system = stdenv.hostPlatform.system;
> +
> +  rsync = pkgs.rsync;
> +
> +in stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation rec {
```
