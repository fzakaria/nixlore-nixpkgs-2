From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.emoji-selector: init at v19
Date: Wed, 15 Jul 2020 02:24:36 +0000
Message-ID: <93155.rc454751683@nixpkgs.nixlore.dev>
In-Reply-To: <93155.patch.b3870815c43d@nixpkgs.nixlore.dev>
References: <93155@nixpkgs.nixlore.dev> <93155.patch.b3870815c43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93155#discussion_r454751683
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/emoji-selector/default.nix b/pkgs/desktops/gnome-3/extensions/emoji-selector/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "emoji-selector-for-gnome";
> +    rev = "${version}";
> +    sha256 = "0x60pg5nl5d73av494dg29hyfml7fbf2d03wm053vx1q8a3pxbyb";
> +  };
> +
> +  uuid = "emoji-selector@maestroschan.fr";
> +
> +  buildInputs = [ glib ];

```suggestion
  nativeBuildInputs = [ glib ];
```
