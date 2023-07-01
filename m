From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Sat, 01 Jul 2023 14:44:30 +0000
Message-ID: <234486.rc1248863149@nixpkgs.nixlore.dev>
In-Reply-To: <234486.rc1245285927@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.rc1245285927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1248863149
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cartridges/default.nix b/pkgs/applications/misc/cartridges/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        You can sort and hide games or download cover art from SteamGridDB.
> +      '';
> +      homepage = "https://apps.gnome.org/app/hu.kramo.Cartridges/";
> +      license = licenses.gpl3Plus;
> +      maintainers = [maintainers.getchoo];
> +      platforms = platforms.linux;
> +    };
> +  }

Also please add the version test.
