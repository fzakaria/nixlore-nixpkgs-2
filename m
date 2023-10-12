From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: refactor drv and add `meta.mainProgram`
Date: Thu, 12 Oct 2023 16:41:41 +0000
Message-ID: <259473.rc1357094340@nixpkgs.nixlore.dev>
In-Reply-To: <259473.rc1357044498@nixpkgs.nixlore.dev>
References: <259473@nixpkgs.nixlore.dev> <259473.rc1357044498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259473#discussion_r1357094340
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -4,29 +4,33 @@
> [...]
> +    libX11
> +    libXScrnSaver
> +  ];
>  
> -  buildInputs = [ libX11 libXScrnSaver ];
> -
> -  meta = with lib; {
> +  meta = {

Went back to the `with lib;` statement.
