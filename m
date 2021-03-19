From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunwait: init at 20201026
Date: Fri, 19 Mar 2021 09:18:34 +0000
Message-ID: <116762.rc597518539@nixpkgs.nixlore.dev>
In-Reply-To: <116762.rc597237519@nixpkgs.nixlore.dev>
References: <116762@nixpkgs.nixlore.dev> <116762.rc597237519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116762#discussion_r597518539
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sunwait/default.nix b/pkgs/applications/misc/sunwait/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +let
> +  pname = "sunwait";
> +  version = "2020-10-26";
> +in stdenv.mkDerivation {
> +  inherit pname version;

I'm removing the let statement, but I'm not adding the rec because it's not needed.
