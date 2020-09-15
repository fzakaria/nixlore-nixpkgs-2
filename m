From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:03:46 +0000
Message-ID: <98044.rc488741144@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488718323@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488718323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488741144
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      };
> +      propagatedBuildInputs = old.propagatedBuildInputs ++ [ pycryptodome ];
> +    }))
> +
> +  ] ++ [
> +    libhandy
> +    libpwquality
> +    gobject-introspection

https://github.com/NixOS/nixpkgs/pull/98044#issuecomment-692775487
