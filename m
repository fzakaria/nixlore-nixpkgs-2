From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dra: init at 2022-08-13
Date: Fri, 07 Apr 2023 03:36:13 +0000
Message-ID: <224041.rc1160411713@nixpkgs.nixlore.dev>
In-Reply-To: <224041.patch.61fc6e29abe2@nixpkgs.nixlore.dev>
References: <224041@nixpkgs.nixlore.dev> <224041.patch.61fc6e29abe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224041#discussion_r1160411713
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dra/default.nix b/pkgs/applications/misc/dra/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "dra";
> +  version = "2022-08-13";

```suggestion
  version = "unstable-2022-08-13";
```
See https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
