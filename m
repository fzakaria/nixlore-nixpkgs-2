From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnat{6,9,10,11}: support building a cross-compiler
Date: Mon, 26 Jul 2021 09:03:47 +0000
Message-ID: <131136.rc676422799@nixpkgs.nixlore.dev>
In-Reply-To: <131136.rc676380832@nixpkgs.nixlore.dev>
References: <131136@nixpkgs.nixlore.dev> <131136.rc676380832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131136#discussion_r676422799
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcc/libada/default.nix b/pkgs/development/libraries/gcc/libada/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  nativeBuildInputs = [
> +    gnat
> +  ];
> +
> +  preConfigure = ''
> +    mkdir -p ../build
> +    buildRoot="$(realpath ../build)"
> +  '';

was checked in by mistake
