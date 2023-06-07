From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-maat: init at 1.0.3
Date: Wed, 07 Jun 2023 14:14:50 +0000
Message-ID: <208350.rc1221676538@nixpkgs.nixlore.dev>
In-Reply-To: <208350.patch.1a8886c0ba86@nixpkgs.nixlore.dev>
References: <208350@nixpkgs.nixlore.dev> <208350.patch.1a8886c0ba86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208350#discussion_r1221676538
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/code-maat/default.nix b/pkgs/development/tools/code-maat/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenvNoCC.mkDerivation rec {
```
