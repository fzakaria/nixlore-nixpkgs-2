From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add easystroke to available packages
Date: Mon, 28 Jun 2021 15:29:43 +0000
Message-ID: <128513.rc659891965@nixpkgs.nixlore.dev>
In-Reply-To: <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
References: <128513@nixpkgs.nixlore.dev> <128513.patch.868b3d05b113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128513#discussion_r659891965
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/easystroke/default.nix b/pkgs/applications/misc/easystroke/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0kgzmwxqgbq3cgp2rvj09j9rk6h7ynbibim4mins3wzalgwy68dv";
> +  };
> +  nativeBuildInputs = [ gnutar bzip2 gnumake boost.dev gtkmm3.dev dbus-glib.dev pkg-config git xorg.xorgserver.dev ];
> +  buildInputs = [ boost gtkmm3 xorg.libXtst intltool dbus-glib xorg.xorgserver ];
> +  buildPhase = ''
> +    # cd $src/easystroke
> +    make
> +  '';

```suggestion
```
based on my testing this is redundant.
