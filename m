From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Fri, 10 Jun 2022 16:04:54 +0000
Message-ID: <172373.rc894686011@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r894686011
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, coreutils
> +, mktemp
> +, findutils
> +, gnugrep
> +, fetchFromGitHub
> +}:
> +stdenvNoCC.mkDerivation rec {
> +  buildInputs = [ makeWrapper ];

Move to just before `installPhase`.
