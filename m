From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Wed, 28 Dec 2022 02:10:17 +0000
Message-ID: <207108.rc1058014776@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1058014776
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,57 @@
> +{ lib
> +, fetchFromGitHub
> +, stdenv
> +, nix
> +, nix-output-monitor
> +}:
> +
> +stdenv.mkDerivation(finalAttrs: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
