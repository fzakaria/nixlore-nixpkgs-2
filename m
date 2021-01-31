From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: init at 8.0
Date: Sun, 31 Jan 2021 14:00:03 +0000
Message-ID: <111416.rc567430748@nixpkgs.nixlore.dev>
In-Reply-To: <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
References: <111416@nixpkgs.nixlore.dev> <111416.patch.9fcc211220ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111416#discussion_r567430748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --add-flags "--nograb" --add-flags "--curses" \
> +      --add-flags "-p /dev/ttyUSB0" --add-flags "-c DS4_noff.xml"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/matlo/GIMX";
> +    description = "Game Input Multiplexer";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
