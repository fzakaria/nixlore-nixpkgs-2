From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofimoji: init at 4.3.0, wtype: init at 2020-09-14
Date: Sun, 27 Sep 2020 22:22:10 +0000
Message-ID: <98972.rc495623202@nixpkgs.nixlore.dev>
In-Reply-To: <98972.patch.d93e6842d42f@nixpkgs.nixlore.dev>
References: <98972@nixpkgs.nixlore.dev> <98972.patch.d93e6842d42f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98972#discussion_r495623202
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wtype/default.nix b/pkgs/tools/wayland/wtype/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "atx";
> +    repo = "wtype";
> +    rev = "74071228dea4047157ae82960a2541ecc431e4a1";
> +    sha256 = "1ncspxpnbwv1vkfmxs58q7aykjb6skaa1pg5sw5h798pss5j80rd";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkg-config wayland ];

I meant `also` into `nativeBuildInputs` along with `buildInputs`. Sorry that this wasn't clear from my comment
