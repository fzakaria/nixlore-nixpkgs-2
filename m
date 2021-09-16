From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 22:57:45 +0000
Message-ID: <138064.rc710553857@nixpkgs.nixlore.dev>
In-Reply-To: <138064.patch.53c4bea5093f@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev> <138064.patch.53c4bea5093f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#discussion_r710553857
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +  ];
> +
> +  buildInputs = [
> +    kColorPicker
> +    kImageAnnotator

I just stumbled upon an existing `kcolorpicker` and `kimageannotator` in `pkgs/top-level/qt5-packages.nix`. I will switch to those if possible.
