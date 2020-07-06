From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add fuzzel
Date: Mon, 06 Jul 2020 03:48:15 +0000
Message-ID: <92390.rc449970015@nixpkgs.nixlore.dev>
In-Reply-To: <92390.patch.2c06cb3b8393@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev> <92390.patch.2c06cb3b8393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390#discussion_r449970015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://codeberg.org/dnkl/fuzzel";
> +    rev = "${version}";
> +    sha256 = "12jv5iwmksygw8nfkxbd9rbi03wnpgb30hczq009aqgy7lyi5zmp";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja scdoc git ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
