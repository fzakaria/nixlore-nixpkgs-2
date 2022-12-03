From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Sat, 03 Dec 2022 07:24:35 +0000
Message-ID: <142626.rc1038743439@nixpkgs.nixlore.dev>
In-Reply-To: <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev> <142626.patch.ea717c7b8f9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#discussion_r1038743439
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sc3-plugins/default.nix b/pkgs/development/libraries/sc3-plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +{ stdenv, lib, fetchgit,
> +  cmake,
> +  supercollider, fftw, libsndfile }:
> +
> +stdenv.mkDerivation {
> +
> +  name = "sc3-plugins";

```suggestion
  pname = "sc3-plugins";
```
