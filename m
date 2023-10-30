From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oreo-cursors-plus: init at unstable-2023-06-05
Date: Mon, 30 Oct 2023 10:01:08 +0000
Message-ID: <258995.rc1375952827@nixpkgs.nixlore.dev>
In-Reply-To: <258995@nixpkgs.nixlore.dev>
References: <258995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258995#discussion_r1375952827
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/oreo-cursors-plus/default.nix b/pkgs/data/icons/oreo-cursors-plus/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      install -dm 755 $out/share/icons
> +      cp -dr --no-preserve='ownership' ./dist/* $out/share/icons/
> +    '';
> +
> +    meta = with lib; {
> +      description = "Colored Material cursors with cute animations";
> +      homepage = "https://github.com/Souravgoswami/oreo-cursors";
> +      license = licenses.gpl2;

The license should be either `gpl2Plus` or `gpl2Only`.
