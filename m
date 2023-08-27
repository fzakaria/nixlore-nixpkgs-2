From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: add some key reverse dependencies to `passthru.tests`
Date: Sun, 27 Aug 2023 22:14:38 +0000
Message-ID: <247045.rc1306730537@nixpkgs.nixlore.dev>
In-Reply-To: <247045.patch.fd76ac4b796c@nixpkgs.nixlore.dev>
References: <247045@nixpkgs.nixlore.dev> <247045.patch.fd76ac4b796c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247045#discussion_r1306730537
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/djvulibre/default.nix b/pkgs/applications/misc/djvulibre/default.nix
> @@ -5,6 +5,11 @@
>  , librsvg
>  , libiconv
>  , bash
> +
> +# for passthru.tests
> +, imagemagick
> +, okular

`okular` is an alias to `plasma5Packages.okular`
