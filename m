From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-genkfs: init at 1.3.2
Date: Wed, 25 Nov 2020 10:47:15 +0000
Message-ID: <99283.rc530277570@nixpkgs.nixlore.dev>
In-Reply-To: <99283.patch.04b7c0aff7c2@nixpkgs.nixlore.dev>
References: <99283@nixpkgs.nixlore.dev> <99283.patch.04b7c0aff7c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99283#discussion_r530277570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/genkfs/default.nix b/pkgs/development/tools/knightos/genkfs/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, asciidoc }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "genkfs";
> +

```suggestion
```
