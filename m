From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-terminal: init at 5.4.34
Date: Wed, 01 Feb 2023 03:49:26 +0000
Message-ID: <213894.rc1092737402@nixpkgs.nixlore.dev>
In-Reply-To: <213894.patch.c6b19541909c@nixpkgs.nixlore.dev>
References: <213894@nixpkgs.nixlore.dev> <213894.patch.c6b19541909c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213894#discussion_r1092737402
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/apps/deepin-terminal/default.nix b/pkgs/desktops/deepin/apps/deepin-terminal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +  buildInputs = [
> +    dtkwidget
> +    dde-qt-dbus-factory
> +    qtx11extras
> +    at-spi2-core
> +    libsecret
> +    chrpath
> +    lxqt.lxqt-build-tools

Aren't this a native build input? Please set strictDeps if possible.
