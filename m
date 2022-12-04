From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp1e-cursors: init at 20221103.2
Date: Sun, 04 Dec 2022 18:24:14 +0000
Message-ID: <202620.rc1039011402@nixpkgs.nixlore.dev>
In-Reply-To: <202620.patch.cff76b9e7cbd@nixpkgs.nixlore.dev>
References: <202620@nixpkgs.nixlore.dev> <202620.patch.cff76b9e7cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202620#discussion_r1039011402
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/simp1e-cursors/default.nix b/pkgs/data/icons/simp1e-cursors/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp -dr --no-preserve='ownership' built_themes/* $out/share/icons/
> +  '';
> +
> +  meta = with lib; {
> +    description = "An aesthetic cursor theme for Linux desktops";
> +    homepage = "https://gitlab.com/cursors/simp1e";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

If it's an "aesthetic cursor theme for Linux desktops", then this should be `platforms = platforms.linux`, or `platforms.unix` at best.
