From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Sun, 11 Apr 2021 15:04:22 +0000
Message-ID: <109146.rc611201832@nixpkgs.nixlore.dev>
In-Reply-To: <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r611201832
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    chmod +x $out/bin/prince
> +
> +    cp -r data doc mods SDLPoP.ini $out/
> +
> +    install -Dm755 data/icon.png $out/share/icons/hicolor/32x32/apps/sdlpop.png
> +
> +    runHook postInstall
> +    # required for this build, to call copyDesktopItems

This is not needed too, even because putting these hooks seems to be the norm nowadays.
