From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Tue, 06 Sep 2022 06:39:56 +0000
Message-ID: <170466.rc963308199@nixpkgs.nixlore.dev>
In-Reply-To: <170466.r1097012533@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev> <170466.r1097012533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#discussion_r963308199
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tokodon/default.nix b/pkgs/applications/misc/tokodon/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    qqc2-desktop-style
> +    qtbase
> +    qtkeychain
> +    qtmultimedia
> +    qtquickcontrols2
> +    qttools
> +    qtwebsockets
> +    wrapQtAppsHook

`wrapQtAppsHook` should go into `nativeBuildInputs`
