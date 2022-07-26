From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Tue, 26 Jul 2022 00:40:53 +0000
Message-ID: <182862.rc929427695@nixpkgs.nixlore.dev>
In-Reply-To: <182862.rc929425001@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.rc929425001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929427695
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "Matrix group messaging app—developement version";
> +    homepage = "https://gitlab.gnome.org/GNOME/fractal";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = lib.teams.gnome.members ++ [ lib.maintainers.anselmschueler ];
> +  };

> That’s invalid syntax, the `with` has to be in brackets.

Figured, couldn't confirm in the moment though and figured you'd know 😅 sorry!
