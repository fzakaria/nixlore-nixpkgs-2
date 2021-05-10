From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] chia: init at 1.1.5
Date: Mon, 10 May 2021 23:25:47 +0000
Message-ID: <122324.rc629744789@nixpkgs.nixlore.dev>
In-Reply-To: <122324.patch.9283635e3f9f@nixpkgs.nixlore.dev>
References: <122324@nixpkgs.nixlore.dev> <122324.patch.9283635e3f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122324#discussion_r629744789
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ghc_filesystem/default.nix b/pkgs/development/libraries/ghc_filesystem/default.nix
> @@ -0,0 +1,20 @@
> +{ stdenv, lib, cmake, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "filesystem";
> +  version = "1.5.4";

```suggestion
  version = "1.5.4";

```
