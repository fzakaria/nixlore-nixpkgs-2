From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ihp-new: init at 0.20.0
Date: Wed, 21 Sep 2022 13:55:30 +0000
Message-ID: <189561.rc976542983@nixpkgs.nixlore.dev>
In-Reply-To: <189561.patch.da8579121945@nixpkgs.nixlore.dev>
References: <189561@nixpkgs.nixlore.dev> <189561.patch.da8579121945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189561#discussion_r976542983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/ihp-new/default.nix b/pkgs/development/web/ihp-new/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, stdenv, fetchFromGitHub, git, makeWrapper }:
> +stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, fetchFromGitHub, git, makeWrapper }:

stdenv.mkDerivation rec {
```
