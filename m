From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 22:36:25 +0000
Message-ID: <103288.rc520918232@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc520885952@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc520885952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520918232
X-GitHub-Login: erictapen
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

Right, failed to invalidate my cache here. I had to bump to 0.7.1.
