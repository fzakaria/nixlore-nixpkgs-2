From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmo: init at 0.18.4
Date: Mon, 09 Oct 2023 06:41:08 +0000
Message-ID: <257247.rc1349906969@nixpkgs.nixlore.dev>
In-Reply-To: <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
References: <257247@nixpkgs.nixlore.dev> <257247.patch.fe25f0bf9120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257247#discussion_r1349906969
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cosmo/default.nix b/pkgs/development/tools/cosmo/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +      url = "https://cosmonic.sh/cosmo-${system}-${version}";
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      cp $src $out/bin/cosmo
> +      chmod +x $out/bin/cosmo
> +    '';

Don't forget the runHook.
