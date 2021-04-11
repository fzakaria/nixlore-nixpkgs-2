From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sun, 11 Apr 2021 13:20:06 +0000
Message-ID: <119058.rc611187878@nixpkgs.nixlore.dev>
In-Reply-To: <119058.rc611085277@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.rc611085277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r611187878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/kime.nix b/nixos/modules/i18n/input-method/kime.nix
> @@ -0,0 +1,52 @@
> [...]
> +        };
> +        example = literalExample ''
> +          {
> +            modules = ["Xim" "Wayland"];
> +          }
> +        '';
> +        description = ''
> +          kime daemon.yaml

Example code should be in example or literalExample.
