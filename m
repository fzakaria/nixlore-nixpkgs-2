From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glimpse: init at 0.2.0
Date: Tue, 10 Nov 2020 12:26:52 +0000
Message-ID: <103288.rc520523381@nixpkgs.nixlore.dev>
In-Reply-To: <103288.rc520495614@nixpkgs.nixlore.dev>
References: <103288@nixpkgs.nixlore.dev> <103288.rc520495614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103288#discussion_r520523381
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glimpse/plugins/default.nix b/pkgs/applications/graphics/glimpse/plugins/default.nix
> @@ -0,0 +1,215 @@
> [...]
> +      name = "lightning-gate";
> +      src = fetchurl {
> +        url = http://registry.gimp.org/files/LightningGate.scm;
> +        sha256 = "181w1zi9a99kn2mfxjp43wkwcgw5vbb6iqjas7a9mhm8p04csys2";
> +      };
> +    };
> +
> +  } // stdenv.lib.optionalAttrs (config.allowAliases or true) {

Done. I've never seen `allowAliases` before, is this even available as a nixpkgs config option? I removed the whole attrs.
