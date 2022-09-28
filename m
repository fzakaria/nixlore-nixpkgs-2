From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Wed, 28 Sep 2022 19:13:36 +0000
Message-ID: <191729.rc982774974@nixpkgs.nixlore.dev>
In-Reply-To: <191729.rc979776478@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.rc979776478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r982774974
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,147 @@
> [...]
> +, libXinerama
> +, libXtst
> +, libXxf86vm
> +, pkg-config
> +, xorgproto
> +, compat28 ? false
> +, compat30 ? true
> +, unicode ? true

We might need `compat30 = false` in the future when [building wxQt](https://docs.wxwidgets.org/trunk/plat_qt_install.html) (which is not in nixpkgs yet, though).
