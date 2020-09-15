From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:01:53 +0000
Message-ID: <98044.rc488739665@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488718323@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488718323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488739665
X-GitHub-Login: mvnetbiz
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

That's in the propagatedBuildInputs, if I take it out it crashes when I try to open a db. Should It go somewhere else? It crashed if I put it in buildInputs too.
