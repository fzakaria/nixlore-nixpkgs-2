From: "bratorange" <bratorange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 12:46:04 +0000
Message-ID: <95422.rc470601654@nixpkgs.nixlore.dev>
In-Reply-To: <95422.rc470597891@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev> <95422.rc470597891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470601654
X-GitHub-Login: bratorange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra_6.nix b/pkgs/applications/science/math/geogebra/geogebra_6.nix
> @@ -0,0 +1,42 @@
> [...]
> +        install -Dm644 "${srcIcon}" \
> +          "$out/share/icons/hicolor/scalable/apps/geogebra.svg"
> +  '';
> +
> +  srcIcon = geogebra.srcIcon;
> +
> +  desktopItem = geogebra.desktopItem;
> +  meta = with stdenv.lib; overrideExisting geogebra.meta { license = licenses.geogebra; maintainers = with maintainers;[ voidless ]; platforms = platforms.linux; };

ahh thanks for the tipp :)
