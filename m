From: "mlvzk" <mlvzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Thu, 24 Sep 2020 22:16:11 +0000
Message-ID: <98630.rc494640835@nixpkgs.nixlore.dev>
In-Reply-To: <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494640835
X-GitHub-Login: mlvzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +      --replace "-Werror" ""
> +    substituteInPlace tools/update_build_version.py \
> +      --replace "not os.path.exists(directory)" "True"
> +  '';
> +
> +  installPhase = ''
> +    pwd
> +    ls -al

these can probably be removed
