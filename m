From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rvvm: init at 0.5-20230125.4de27d7
Date: Fri, 27 Jan 2023 03:06:12 +0000
Message-ID: <212710.rc1088548221@nixpkgs.nixlore.dev>
In-Reply-To: <212710.patch.b67ea20d4ca3@nixpkgs.nixlore.dev>
References: <212710@nixpkgs.nixlore.dev> <212710.patch.b67ea20d4ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212710#discussion_r1088548221
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/rvvm/default.nix b/pkgs/applications/virtualization/rvvm/default.nix
> @@ -0,0 +1,36 @@
> +{ lib, stdenv, fetchFromGitHub, SDL_compat }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "rvvm";
> +  version = "0.5-20230125.${builtins.substring 0 7 src.rev}";

The nixpkgs naming convention for unstable packages is `unstable-YYYY-MM-DD`
