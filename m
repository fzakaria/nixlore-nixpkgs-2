From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 02:40:52 +0000
Message-ID: <119986.rc617161248@nixpkgs.nixlore.dev>
In-Reply-To: <119986.rc617131409@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.rc617131409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617161248
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
> @@ -90,16 +109,42 @@ stdenv.mkDerivation rec {
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen
> +    graphviz
> +    pkg-config
> +    lndir
> +  ]
> +  # wanted by configuration on linux, doesn't seem to affect performance

no effect on closure size, i'll note that in the comment (i seem to recall the hash of the kicad binary (sha256sum) (binary not wrapper) changed)
