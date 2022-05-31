From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 10:46:35 +0000
Message-ID: <174156.rc885487759@nixpkgs.nixlore.dev>
In-Reply-To: <174156.rc885125783@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.rc885125783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885487759
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, fetchFromGitHub
> +, sunwait
> +, wallutils
> +, rPackages
> +, pkgs
> +}:
> +
> +stdenv.mkDerivation rec {

To use `stdenvNoCC` you'd have to change the input to the function above as well where it says `stdenv` :slightly_smiling_face:

Otherwise it's not in scope.
