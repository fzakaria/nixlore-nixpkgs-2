From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miranda: init at 2.066
Date: Fri, 09 Oct 2020 17:34:18 +0000
Message-ID: <100085.rc502577747@nixpkgs.nixlore.dev>
In-Reply-To: <100085.rc502576976@nixpkgs.nixlore.dev>
References: <100085@nixpkgs.nixlore.dev> <100085.rc502576976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100085#discussion_r502577747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/miranda/default.nix b/pkgs/development/compilers/miranda/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, gcc }:
> +
> +stdenv.mkDerivation rec {
> +  version = "2.066";
> +  name = "${version}";

Or maybe `miranda`..
