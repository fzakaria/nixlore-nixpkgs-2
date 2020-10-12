From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofer: init at 2.30b
Date: Mon, 12 Oct 2020 14:13:30 +0000
Message-ID: <100171.rc503324734@nixpkgs.nixlore.dev>
In-Reply-To: <100171@nixpkgs.nixlore.dev>
References: <100171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100171#discussion_r503324734
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gofer/default.nix b/pkgs/development/compilers/gofer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/bin
> +    mv gofc goferc $out/bin
> +  '';
> +
> +  hardeningDisable = [ "format" ];
> +
> +  src = builtins.fetchTarball {
> +    url = "http://web.cecs.pdx.edu/\~mpj/goferarc/gofer230b.tar.gz";

version above (2.30a) mismatches version from archive name gofer230b.tar.gz (2.30b).
