From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] figma: init at 0.8.1
Date: Wed, 01 Sep 2021 19:46:11 +0000
Message-ID: <136387.rc700523699@nixpkgs.nixlore.dev>
In-Reply-To: <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
References: <136387@nixpkgs.nixlore.dev> <136387.patch.2e3b206f123c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136387#discussion_r700523699
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/figma/default.nix b/pkgs/applications/graphics/figma/default.nix
> @@ -0,0 +1,150 @@
> [...]
> +
> +    # Link icons
> +    mkdir -p $out/share/icons
> +    cp -r ${figma-exec}/share/icons/. $out/share/icons/
> +
> +    # Link desktop item
> +    mkdir -p $out/share/applications
> +    ln -s ${desktop-item}/share/applications/* $out/share/applications

use the desktopItem attribute instead
