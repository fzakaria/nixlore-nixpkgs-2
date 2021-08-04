From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pkgs/development: deprecate phases
Date: Wed, 04 Aug 2021 09:28:02 +0000
Message-ID: <132449.rc682448135@nixpkgs.nixlore.dev>
In-Reply-To: <132449.rc682414292@nixpkgs.nixlore.dev>
References: <132449@nixpkgs.nixlore.dev> <132449.rc682414292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132449#discussion_r682448135
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -242,7 +236,6 @@ let
>  
>        buildInputs = [ ispell perl hunspell ];
>  
> -      phases = ["unpackPhase" "installPhase"];

i added `dontBuild = true;`
