From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: libiscsi support
Date: Tue, 29 Dec 2020 05:07:40 +0000
Message-ID: <95274.rc549569499@nixpkgs.nixlore.dev>
In-Reply-To: <95274.patch.c2058833d76a@nixpkgs.nixlore.dev>
References: <95274@nixpkgs.nixlore.dev> <95274.patch.c2058833d76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95274#discussion_r549569499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiscsi/default.nix b/pkgs/development/libraries/libiscsi/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook }:
> +stdenv.mkDerivation rec {
> +  pname = "libiscsi";
> +  version = "1.19.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.19.0";

  src = fetchFromGitHub {
```
