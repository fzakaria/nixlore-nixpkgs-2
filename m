From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Wed, 31 Aug 2022 19:00:41 +0000
Message-ID: <188890.rc959929483@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r959929483
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      fi
> +    done;
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper unzip copyDesktopItems ];
> +  buildInputs = [ libicns imagemagick ];
> +
> +  desktopItems = [ desktopItem ];

You can move `desktopItem` from the `let` block directly here.
