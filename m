From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: init at v1.0.0
Date: Sat, 13 May 2023 21:42:11 +0000
Message-ID: <231704.rc1193043345@nixpkgs.nixlore.dev>
In-Reply-To: <231704.patch.d29f7bb053a0@nixpkgs.nixlore.dev>
References: <231704@nixpkgs.nixlore.dev> <231704.patch.d29f7bb053a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231704#discussion_r1193043345
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/fonts/truetype
> +    cd ttf
> +    cp *.ttf $out/share/fonts/truetype

How about copying other formats as well ? Especially the `opentype` ?
