From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gyb: init at 1.62
Date: Mon, 05 Sep 2022 07:20:28 +0000
Message-ID: <173077.rc962564170@nixpkgs.nixlore.dev>
In-Reply-To: <173077.rc939455662@nixpkgs.nixlore.dev>
References: <173077@nixpkgs.nixlore.dev> <173077.rc939455662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173077#discussion_r962564170
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gyb/default.nix b/pkgs/tools/backup/gyb/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,${python3.sitePackages}}
> +    mv gyb.py "$out/bin/gyb"
> +    mv *.py "$out/${python3.sitePackages}/"

@austinbutler You might could ask upstream if they could add a simple setup.py for installation
