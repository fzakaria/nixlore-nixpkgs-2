From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 20 Feb 2023 13:50:26 +0000
Message-ID: <216245.rc1111984668@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1111984668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      }
> +
> +      mkdir -p $out/bin
> +      ln -s ${libDir}/cli.py $out/bin/howdy
> +      chmod +x $out/bin/howdy
> +
> +      mkdir -p "$out/share/bash-completion/completions"
> +      cp howdy/src/autocomplete/howdy "$out/share/bash-completion/completions/howdy"

Please use installCompletion
