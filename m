From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.4.2 -> 2.5.0
Date: Fri, 09 Sep 2022 22:55:56 +0000
Message-ID: <190138.rc967529087@nixpkgs.nixlore.dev>
In-Reply-To: <190138.patch.eb80520f8348@nixpkgs.nixlore.dev>
References: <190138@nixpkgs.nixlore.dev> <190138.patch.eb80520f8348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190138#discussion_r967529087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -12,18 +12,18 @@
> [...]
> -, swig
> +, swig4
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pythonocc-core";
> -  version = "7.5.1";
> +  version = "7.6.2";

That should be a separate commit
