From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Thu, 26 Jan 2023 06:48:29 +0000
Message-ID: <205407.rc1087482068@nixpkgs.nixlore.dev>
In-Reply-To: <205407.rc1086917858@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.rc1086917858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1087482068
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  '';
> +
> +  postBuild = ''
> +    cd "thirdparty"
> +    make install-smlnj-lib
> +    make install-mlyacc-lib
> +    cd ".."
> +  '';

Good call. I don't know `make` so it's a bit hard for me to read/understand.
