From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roogle: init at 0.1.4
Date: Wed, 29 Sep 2021 13:29:42 +0000
Message-ID: <139893.rc718514610@nixpkgs.nixlore.dev>
In-Reply-To: <139893.patch.d243845a84ea@nixpkgs.nixlore.dev>
References: <139893@nixpkgs.nixlore.dev> <139893.patch.d243845a84ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139893#discussion_r718514610
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/roogle/default.nix b/pkgs/development/tools/rust/roogle/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1h0agialbvhhiijkdnr47y7babq432limdl6ag2rmjfs7yishn4r";
> +  };
> +
> +  cargoSha256 = "sha256-CzFfFKTmBUAafk8PkkWmUkRIyO+yEhmCfN1zsLRq4Iw=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/roogle
> +    cp -r assets $out/share/roogle

or install could be used to do this in one go.
