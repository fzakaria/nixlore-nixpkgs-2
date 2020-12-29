From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emulsion: init at 7.2
Date: Tue, 29 Dec 2020 17:35:41 +0000
Message-ID: <107831.rc549789226@nixpkgs.nixlore.dev>
In-Reply-To: <107831.rc549751726@nixpkgs.nixlore.dev>
References: <107831@nixpkgs.nixlore.dev> <107831.rc549751726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107831#discussion_r549789226
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/emulsion/default.nix b/pkgs/applications/graphics/emulsion/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    Foundation
> +    OpenGL
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D $releaseDir/emulsion $out/bin/emulsion
> +  '' + lib.optionals (stdenv.isLinux) ''

``
error: cannot coerce a list to a string, at /home/bart/source/nixpkgs/pkgs/applications/graphics/emulsion/default.nix:67:18
``
