From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: init at 3.6.2
Date: Sun, 04 Sep 2022 09:00:40 +0000
Message-ID: <187023.rc962277635@nixpkgs.nixlore.dev>
In-Reply-To: <187023.rc960097231@nixpkgs.nixlore.dev>
References: <187023@nixpkgs.nixlore.dev> <187023.rc960097231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187023#discussion_r962277635
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  #checkPhase = ''
> +  #  ant -f build/build.xml check
> +  #'';
> +
> +  installPhase = ''
> +    ant -Dprefix=$out/share/ -f build/build.xml install
> +
> +    # see $installdir/DataExplorer for the upstream wrapper script but we make

I tried to clarify the rationale.
