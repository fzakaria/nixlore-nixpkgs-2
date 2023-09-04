From: "mk3z" <mk3z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] posy-cursors: init at 1.6
Date: Mon, 04 Sep 2023 07:33:47 +0000
Message-ID: <253172.rc1314545501@nixpkgs.nixlore.dev>
In-Reply-To: <253172.rc1314320393@nixpkgs.nixlore.dev>
References: <253172@nixpkgs.nixlore.dev> <253172.rc1314320393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253172#discussion_r1314545501
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/posy-cursors/default.nix b/pkgs/data/icons/posy-cursors/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    cp -r Posy_Cursor* $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "Posy's Improved Cursors for Linux";
> +    homepage = "https://github.com/simtrami/posy-improved-cursor-linux";
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ mkez ];

Sadly the original creator has not specified a license: [http://www.michieldb.nl/other/cursors/](http://www.michieldb.nl/other/cursors/).
Other packages distributing this same cursor theme are also don't have a license specified: [AUR](https://aur.archlinux.org/packages/posy-improved-cursors), [opendesktop](https://www.opendesktop.org/p/1795042).
