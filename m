From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Tue, 22 Nov 2022 13:24:21 +0000
Message-ID: <167234.rc1029322840@nixpkgs.nixlore.dev>
In-Reply-To: <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev> <167234.patch.16a293e2120b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#discussion_r1029322840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
> @@ -1,16 +1,57 @@
> [...]
> +      url = "https://github.com/gramps-project/gramps/commit/1e95d8a6b5193d655d8caec1e6ab13628ad123db.patch";
> +      sha256 = "sha256-2riWB13Yl+tk9+Tuo0YDLoxY2Rc0xrJKfb+ZU7Puzxk=";
> +    })
> +  ];
> +
> +  # https://github.com/NixOS/nixpkgs/issues/149812
> +  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
> +  strictDeps = false;

Try moving gobject-introspection into nativeBuildInputs
