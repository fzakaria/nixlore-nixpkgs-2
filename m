From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Tue, 24 Nov 2020 17:06:50 +0000
Message-ID: <103560.rc529738174@nixpkgs.nixlore.dev>
In-Reply-To: <103560.rc529129202@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.rc529129202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r529738174
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix b/pkgs/applications/editors/jupyter-kernels/clojupyter/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/clojupyter
> +    cp "$uberjar" $out/share/clojupyter
> +  '';
> +
> +  # doCheck = false;

Not sure! I haven't tried because we need to prove we can get past the classpath and reproducibility issues first.
