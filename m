From: "0xd61" <0xd61@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Wed, 29 Jun 2022 12:29:33 +0000
Message-ID: <179500.rc909569635@nixpkgs.nixlore.dev>
In-Reply-To: <179500.rc909136518@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.rc909136518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r909569635
X-GitHub-Login: 0xd61
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gf/default.nix b/pkgs/development/tools/misc/gf/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +
> +  buildPhase = ''
> +    extra_flags=-DUI_FREETYPE_SUBPIXEL ./build.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"

done
