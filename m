From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added Orchis-Theme and Reversal-Icon-Theme
Date: Mon, 02 Nov 2020 09:14:25 +0000
Message-ID: <102406.rc515831223@nixpkgs.nixlore.dev>
In-Reply-To: <102406.rc515703480@nixpkgs.nixlore.dev>
References: <102406@nixpkgs.nixlore.dev> <102406.rc515703480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102406#discussion_r515831223
X-GitHub-Login: Icy-Thought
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

Checked the installation script and noticed that `bc` was not a used package. Not certain about it being used during runtime since the author did not mention anything regarding that matter in their `README.md` and thus I decided to exclude it from the `default.nix` file.
