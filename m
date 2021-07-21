From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 21 Jul 2021 08:24:30 +0000
Message-ID: <130105.rc673765149@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc673241074@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc673241074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673765149
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}
> +
> +    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/
> +
> +    ln -s $out/opt/${binaryName}/aether.png $out/share/icons/hicolor/512x512/apps/
> +    ln -s "${desktopItem}/share/applications" $out/share/

See https://github.com/NixOS/nixpkgs/pull/130105#discussion_r673241053
