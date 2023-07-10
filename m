From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: allow cross-compile
Date: Mon, 10 Jul 2023 16:40:43 +0000
Message-ID: <242507.rc1258581500@nixpkgs.nixlore.dev>
In-Reply-To: <242507.rc1257646306@nixpkgs.nixlore.dev>
References: <242507@nixpkgs.nixlore.dev> <242507.rc1257646306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242507#discussion_r1258581500
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -14,14 +15,25 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-vEjFeHSJl+yAtatYJEnu+r9hmOr/kZOgIbSUXR/c8WU=";
>    };
>  
> -  dontConfigure = true;

Ok then.
