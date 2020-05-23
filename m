From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris2: init at version 0.2.0-840e020
Date: Sat, 23 May 2020 16:18:34 +0000
Message-ID: <88645.rc429559069@nixpkgs.nixlore.dev>
In-Reply-To: <88645.rc429522319@nixpkgs.nixlore.dev>
References: <88645@nixpkgs.nixlore.dev> <88645.rc429522319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88645#discussion_r429559069
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +# Uses scheme to bootstrap the build of idris2
> +stdenv.mkDerivation {
> +  name = "idris2";
> +  version = "0.2.0-840e020";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ clang chez ];

Ah, good point. Thanks!
