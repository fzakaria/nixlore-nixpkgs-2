From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tdlib: 1.6.0 -> 1.6.9
Date: Wed, 28 Oct 2020 22:32:32 +0000
Message-ID: <101948.rc513801114@nixpkgs.nixlore.dev>
In-Reply-To: <101948.patch.2a184865c54d@nixpkgs.nixlore.dev>
References: <101948@nixpkgs.nixlore.dev> <101948.patch.2a184865c54d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101948#discussion_r513801114
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdlib/default.nix b/pkgs/development/libraries/tdlib/default.nix
> @@ -1,14 +1,20 @@
>  { fetchFromGitHub, gperf, openssl, readline, zlib, cmake, stdenv }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.6.0";
> +  version = "1.6.9";

Since there is no tag and https://github.com/tdlib/td/commit/32f2338bd199dd06a1b4b5f1ad14f2d4f2868f01 is just a random commit
```suggestion
  version = "unstable-2020-10-25";
```
