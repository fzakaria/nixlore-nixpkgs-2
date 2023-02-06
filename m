From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-compressor: init at 5.12.9
Date: Mon, 06 Feb 2023 01:42:56 +0000
Message-ID: <214771.rc1096871480@nixpkgs.nixlore.dev>
In-Reply-To: <214771.patch.bad653dbc272@nixpkgs.nixlore.dev>
References: <214771@nixpkgs.nixlore.dev> <214771.patch.bad653dbc272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214771#discussion_r1096871480
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-compressor/default.nix b/pkgs/desktops/deepin/apps/deepin-compressor/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DVERSION=${version}"
> +    "-DUSE_TEST=OFF"
> +  ];
> +
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"

Don't forget that comment.
