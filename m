From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] super-tiny-icons: init at 2022-11-07
Date: Tue, 08 Nov 2022 11:35:30 +0000
Message-ID: <200066.rc1016500508@nixpkgs.nixlore.dev>
In-Reply-To: <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
References: <200066@nixpkgs.nixlore.dev> <200066.patch.b111623c4a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200066#discussion_r1016500508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/super-tiny-icons/default.nix b/pkgs/data/icons/super-tiny-icons/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    install -Dm644 -t $doc/share/doc/SuperTinyIcons/ \
> +      $src/CODE_OF_CONDUCT.md \
> +      $src/CONTRIBUTING.md \
> +      $src/ISSUE_TEMPLATE.md \
> +      $src/LICENSE \
> +      $src/README.md
> +

We normally do not copy all this stuff because NixOS has no easy way to browse them all.
