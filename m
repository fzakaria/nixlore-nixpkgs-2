From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 11:33:03 +0000
Message-ID: <103288.rc520494059@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc520444566@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc520444566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520494059
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
> @@ -0,0 +1,260 @@
> [...]
> +      meta = with stdenv.lib; {
> +        description = "GIMP plug-in to do the fourier transform";
> +        homepage = "https://people.via.ecp.fr/~remi/soft/gimp/gimp_plugin_en.php3#fourier";
> +        license = with licenses; [ gpl3Plus ];
> +      };
> +    };
> +
> +    focusblur = pluginDerivation rec {

Makes sense. I removed `focusBlur`, `texturize` and `exposureBlend`.
