From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nlohmann_json: 3.9.1 -> 3.10.2 and make checkPhase work
Date: Sun, 12 Sep 2021 12:26:35 +0000
Message-ID: <137019.rc706830127@nixpkgs.nixlore.dev>
In-Reply-To: <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
References: <137019@nixpkgs.nixlore.dev> <137019.patch.1172c99c506e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137019#discussion_r706830127
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlohmann_json/default.nix b/pkgs/development/libraries/nlohmann_json/default.nix
> @@ -1,41 +1,47 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake
> +{ stdenv
> +, lib
> +, fetchFromGitHub
> +, callPackage

Unused argument.

```suggestion
```
