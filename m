From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Mon, 01 May 2023 21:50:01 +0000
Message-ID: <227053.rc1181919680@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1181919680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,400 @@
> [...]
> +    ''
> +      mkdir -p $out/bin
> +      mkdir -p $out/usr/lib
> +      cp -Lr staging/Zotero_linux $out/usr/lib/zotero-bin-${version}
> +      ln -s $out/usr/lib/zotero-bin-${version}/zotero $out/bin
> +
> +      mkdir -p $out/share/applications
> +      cp ${desktopItem}/share/applications/* $out/share/applications/

Please use copyDesktopItems
