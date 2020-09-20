From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluej: init at 4.2.2
Date: Sun, 20 Sep 2020 10:34:03 +0000
Message-ID: <98204.rc491677757@nixpkgs.nixlore.dev>
In-Reply-To: <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
References: <98204@nixpkgs.nixlore.dev> <98204.patch.090cc5d6ea54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98204#discussion_r491677757
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej/default.nix b/pkgs/applications/editors/bluej/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = [ jetbrains.jdk ];
> +
> +  unpackPhase = ''
> +    ar xf $src
> +    tar xf data.tar.xz
> +  '';

This will be removed if the proper src will be used.
