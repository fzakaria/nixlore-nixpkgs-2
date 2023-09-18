From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimix-cursor-theme: init at 2020-02-24
Date: Mon, 18 Sep 2023 21:33:38 +0000
Message-ID: <255963.rc1329307356@nixpkgs.nixlore.dev>
In-Reply-To: <255963.rc1329278927@nixpkgs.nixlore.dev>
References: <255963@nixpkgs.nixlore.dev> <255963.rc1329278927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255963#discussion_r1329307356
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/vimix-cursor-theme/default.nix b/pkgs/data/icons/vimix-cursor-theme/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p            $out/share/icons/Vimix-cursors{,-white}
> +
> +    cp -r dist/*        $out/share/icons/Vimix-cursors
> +    cp -r dist-white/*  $out/share/icons/Vimix-cursors-white
> +  '';
> +
> +  meta = with lib; {
> +    description = "An x-cursor theme inspired by Materia design and based on capitaine-cursors.";

~~seems like a typo based on https://github.com/vinceliuice/vimix-gtk-themes#readme by the same creator~~ ah they mention materia as well, nvm
either way, period at the end should be removed
