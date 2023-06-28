From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogui: 1.4.9 -> 1.5.3
Date: Wed, 28 Jun 2023 15:13:29 +0000
Message-ID: <240190.rc1245385600@nixpkgs.nixlore.dev>
In-Reply-To: <240190.patch.62773abc0fef@nixpkgs.nixlore.dev>
References: <240190@nixpkgs.nixlore.dev> <240190.patch.62773abc0fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240190#discussion_r1245385600
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gogui/default.nix b/pkgs/games/gogui/default.nix
> @@ -1,28 +1,86 @@
> [...]
> +    for i in src/net/sf/gogui/images/gogui-{black,white,setup}.svg; do
> +      convert $i -resize 8x8 src/net/sf/gogui/images/$(basename $i .svg)-8x8.png
> +    done
> +
> +    ant -Ddocbook-xsl.dir=${docbook-xsl-ns}/xml/xsl/docbook
> +  '';
> +
>    installPhase = ''

Missing hooks
