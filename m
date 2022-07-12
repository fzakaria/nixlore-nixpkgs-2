From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Tue, 12 Jul 2022 20:50:22 +0000
Message-ID: <180865.rc919415777@nixpkgs.nixlore.dev>
In-Reply-To: <180865.rc918148922@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev> <180865.rc918148922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#discussion_r919415777
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/boron/default.nix b/pkgs/development/interpreters/boron/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    export DESTDIR=$out
> +    make -j
> +    mkdir -p $out/include/boron
> +    cp include/* $out/include/boron
> +  '';

Applied in https://github.com/NixOS/nixpkgs/pull/180865/commits/3fbaaa44942c196d937dc451ffcc88ea86e3ec32 , thanks
