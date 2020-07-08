From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 06:39:55 +0000
Message-ID: <92657.rc451315740@nixpkgs.nixlore.dev>
In-Reply-To: <92657.patch.cc1fadf581a0@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.patch.cc1fadf581a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451315740
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "dashesy";
> +    repo = "cc-tool";
> +    rev = "19e707eafaaddee8b996ad27a9f3e1aafcb900d2";
> +    sha256 = "1f78j498fdd36xbci57jkgh25gq14g3b6xmp76imdpar0jkpyljv";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ libusb1 boost autoconf libtool automake ];

`autoconf`, `libtool`, and `automake` should be in `nativeBuildInputs`. But see my comment about `autoreconfHook`.
