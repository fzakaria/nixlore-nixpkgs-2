From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pango:_1.47.0_=E2=86=92_1.48.3?=
Date: Sun, 14 Mar 2021 21:15:33 +0000
Message-ID: <116347.rc593962056@nixpkgs.nixlore.dev>
In-Reply-To: <116347.rc593956646@nixpkgs.nixlore.dev>
References: <116347@nixpkgs.nixlore.dev> <116347.rc593956646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116347#discussion_r593962056
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -1,57 +1,88 @@
> [...]
> +  ] ++ lib.optionals x11Support [
> +    libXft
> +  ];
>  
>    mesonFlags = [
> -    "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
> +    "-Dgtk_doc=true"
>    ] ++ lib.optionals stdenv.isDarwin [

Done.
