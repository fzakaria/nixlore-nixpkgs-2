From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Thu, 06 Apr 2023 00:53:03 +0000
Message-ID: <222633.rc1159185786@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1157814438@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1157814438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1159185786
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    fi
> +  '';
> +  mainProgram = if stdenv.hostPlatform.system == "i686-linux" then "etl.i386" else "etl.x86_64";
> +in stdenv.mkDerivation rec {
> +  pname = pkgname;
> +  inherit version;
> +
> +  src = fetchgit {

Switched to fetchFromGitHub
