From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swaysettings: init at 0.3.0
Date: Sat, 04 Jun 2022 16:24:58 +0000
Message-ID: <175197.rc889590151@nixpkgs.nixlore.dev>
In-Reply-To: <175197.r995929295@nixpkgs.nixlore.dev>
References: <175197@nixpkgs.nixlore.dev> <175197.r995929295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175197#discussion_r889590151
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/swaysettings/default.nix b/pkgs/tools/system/swaysettings/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    '';
> +    homepage = "https://github.com/ErikReider/SwaySettings";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +  };
> +
> +  postPatch = ''
> +    chmod +x /build/source/build-aux/meson/postinstall.py # not necessary here

If not needed, remove it.

Also, `meta` should be the last thing on the expression.
