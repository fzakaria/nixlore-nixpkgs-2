From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compilers/nim: do not modify hardening flags
Date: Tue, 18 Jul 2023 10:59:43 +0000
Message-ID: <243803.rc1266607923@nixpkgs.nixlore.dev>
In-Reply-To: <243803.patch.5618a3ee6607@nixpkgs.nixlore.dev>
References: <243803@nixpkgs.nixlore.dev> <243803.patch.5618a3ee6607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243803#discussion_r1266607923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/ws/default.nix b/pkgs/development/nim-packages/ws/default.nix
> @@ -0,0 +1,17 @@
> +{ lib, buildNimPackage, fetchFromGitHub }:
> +
> +buildNimPackage (final: {

```suggestion
buildNimPackage (finalAttrs: {
```
that is the standard name we are using
