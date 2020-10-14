From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-mktiupgrade: init at 1.1.6
Date: Wed, 14 Oct 2020 13:55:33 +0000
Message-ID: <99374.rc504698098@nixpkgs.nixlore.dev>
In-Reply-To: <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
References: <99374@nixpkgs.nixlore.dev> <99374.patch.f8ca1bebdf8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99374#discussion_r504698098
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/mktiupgrade/default.nix b/pkgs/development/tools/knightos/mktiupgrade/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "15y3rxvv7ipgc80wrvrpksxzdyqr21ywysc9hg6s7d3w8lqdq8dm";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ asciidoc libxslt.bin docbook_xsl ];
> +
> +  hardeningDisable = [ "format" ];

Is this necessary? The derivation builds fine without this, but I can't test whether the program works properly, since I do not have the hardware.
