From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 21:30:50 +0000
Message-ID: <103288.rc520886140@nixpkgs.nixlore.dev>
In-Reply-To: <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.patch.ae6023bfda58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520886140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
> @@ -0,0 +1,199 @@
> [...]
> +      # Layer/Liquid Rescale
> +      name = "lqr-plugin-0.6.1";
> +      buildInputs = with pkgs; [ liblqr1 ];
> +      src = fetchurl {
> +        url = "https://github.com/pixlsus/registry.gimp.org_static/raw/master/registry.gimp.org/files/gimp-lqr-plugin-0.6.1.tar.bz2";
> +        sha256 = "00hklkpcimcbpjly4rjhfipaw096cpy768g9wixglwrsyqhil7l9";
> +      };
> +      #postInstall = ''mkdir -p $out/nix-support; echo "${liblqr1}" > "$out/nix-support/propagated-user-env-packages"'';

we probably do not need comments like this.
