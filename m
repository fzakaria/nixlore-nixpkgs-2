From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartridges: init at 2.0.4
Date: Fri, 30 Jun 2023 18:02:56 +0000
Message-ID: <234486.rc1248140081@nixpkgs.nixlore.dev>
In-Reply-To: <234486.rc1245285927@nixpkgs.nixlore.dev>
References: <234486@nixpkgs.nixlore.dev> <234486.rc1245285927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234486#discussion_r1248140081
X-GitHub-Login: getchoo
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

i took most of the suggestions here besides using passthru for the version. i just prefer `rec`
