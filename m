From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remontoire: init at 20220619
Date: Tue, 15 Aug 2023 19:51:42 +0000
Message-ID: <249141.rc1295045300@nixpkgs.nixlore.dev>
In-Reply-To: <249141.rc1293636093@nixpkgs.nixlore.dev>
References: <249141@nixpkgs.nixlore.dev> <249141.rc1293636093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249141#discussion_r1295045300
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remontoire/default.nix b/pkgs/applications/misc/remontoire/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    chmod +x build-aux/meson/postinstall.py
> +    patchShebangs build-aux/meson/postinstall.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "Remontoire is a small GTK app for presenting keybinding hints";
> +    homepage = "https://github.com/regolith-linux/remontoire";
> +    license = licenses.gpl3;

done
