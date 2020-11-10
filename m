From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 21:30:27 +0000
Message-ID: <103288.rc520885952@nixpkgs.nixlore.dev>
In-Reply-To: <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520885952
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +    lqrPlugin = pluginDerivation {
> +      # menu:
> +      # Layer/Liquid Rescale
> +      name = "lqr-plugin-0.6.1";
> +      buildInputs = with pkgs; [ liblqr1 ];
> +      src = fetchurl {
> +        url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/gimp-lqr-plugin-0.6.1.tar.bz2";

still broken
