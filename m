From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite-shell: init at 44
Date: Sun, 10 Jan 2021 11:27:06 +0000
Message-ID: <108714.rc554553071@nixpkgs.nixlore.dev>
In-Reply-To: <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
References: <108714@nixpkgs.nixlore.dev> <108714.patch.2c9a72d98eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108714#discussion_r554553071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix b/pkgs/desktops/gnome-3/extensions/unite-shell/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "0nqc1q2yz4xa3fdfx45w6da1wijmdwzhdrch0mqwblgbpjr4fs9g";
> +  };
> +
> +  uuid = "unite@hardpixel.eu";
> +
> +  nativeBuildInputs = [ glib ];
> +
> +  buildInputs = [ xorg.xprop ];

```suggestion
  buildInputs = [ xprop ];
```
