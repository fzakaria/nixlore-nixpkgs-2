From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added Orchis-Theme and Reversal-Icon-Theme
Date: Mon, 02 Nov 2020 01:36:21 +0000
Message-ID: <102406.rc515703480@nixpkgs.nixlore.dev>
In-Reply-To: <102406.patch.db034688d24b@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev> <102406.patch.db034688d24b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406#discussion_r515703480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/reversal-icon-theme/default.nix b/pkgs/data/icons/reversal-icon-theme/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "Reversal-icon-theme";
> +    owner = "yeyushengfan258";
> +    rev = "fb6cb29e02991915931cf1ed9b88d5257f177ed2";
> +    sha256 = "15vml083kd40hzfb6s1f5xndwqz6ys58sg076cvpz9vsbxhwbjnl";
> +  };
> +
> +  buildInputs = [ gtk3 gnome-themes-extra gtk-engine-murrine bc ];

I looked at some other themes and they listed as gtk3 as native input. I think this could also be the case here. Also is bc required for the installer or at runtime?
