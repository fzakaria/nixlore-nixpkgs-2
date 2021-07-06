From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Tue, 06 Jul 2021 11:13:49 +0000
Message-ID: <128889.rc664461693@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc664159722@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc664159722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r664461693
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchFromGitHub, lib, autoPatchelfHook, cmake, tbb, llvmPackages_latest, xxHash, zlib, openssl }:
> +stdenv.mkDerivation rec {

The line is long enough. How about:

```nix
{
  stdenv,
  fetchFromGitHub,
  …
  openssl,
}:
```
?
