From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texstudio: 4.5.1 -> 4.5.2
Date: Sun, 07 May 2023 18:54:16 +0000
Message-ID: <230531.rc1186898537@nixpkgs.nixlore.dev>
In-Reply-To: <230531.patch.3f229e3f9db3@nixpkgs.nixlore.dev>
References: <230531@nixpkgs.nixlore.dev> <230531.patch.3f229e3f9db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230531#discussion_r1186898537
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/texstudio/default.nix b/pkgs/applications/editors/texstudio/default.nix
> @@ -1,21 +1,21 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ qmake wrapQtAppsHook pkg-config ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook pkg-config ];
>    buildInputs = [ qtbase qtscript qtsvg poppler zlib ];
>  
> -  qmakeFlags = [ "NO_APPDATA=True" ];
> +  cmakeFlags = [ "NO_APPDATA=True" ];

`NO_APPDATA=True` does not seem to be a valid flag. Is the line still necessary?
