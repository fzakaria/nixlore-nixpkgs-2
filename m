From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 110 -> 115+unstable=2021-08-18
Date: Thu, 30 Sep 2021 14:59:42 +0000
Message-ID: <140043.rc719496326@nixpkgs.nixlore.dev>
In-Reply-To: <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
References: <140043@nixpkgs.nixlore.dev> <140043.patch.ad7eb5b4e60f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140043#discussion_r719496326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/higan/default.nix b/pkgs/misc/emulators/higan/default.nix
> @@ -1,135 +1,158 @@
> [...]
> +    install higan-ui/resource/higan.desktop -t ${placeholder "out"}/share/applications/
> +    install icarus/resource/icarus.desktop -t ${placeholder "out"}/share/applications/
> +
> +    install -d ${placeholder "out"}/share/pixmaps
> +    install higan/higan/resource/higan.svg ${placeholder "out"}/share/pixmaps/higan-icon.svg
> +    install higan/higan/resource/logo.png ${placeholder "out"}/share/pixmaps/higan-icon.png
> +    install icarus/resource/icarus.svg ${placeholder "out"}/share/pixmaps/icarus-icon.svg
> +    install icarus/resource/icarus.png ${placeholder "out"}/share/pixmaps/icarus-icon.png

``${placeholder "out"}`` => ``$out``
