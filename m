From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 15:57:05 +0000
Message-ID: <127003.rc652829686@nixpkgs.nixlore.dev>
In-Reply-To: <127003.patch.7585fae73030@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.patch.7585fae73030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r652829686
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qoauth/default.nix b/pkgs/development/libraries/qoauth/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "qoauth-2.0.0";
> +stdenv.mkDerivation rec {
> +  pname = "qoauth";
> +  version = "2.0.0";
>  
>    src = fetchurl {

This should use fetchFromGitHub.
