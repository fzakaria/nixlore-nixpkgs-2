From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37: remove leftovers
Date: Mon, 23 Jan 2023 08:34:00 +0000
Message-ID: <211079.rc1083760816@nixpkgs.nixlore.dev>
In-Reply-To: <211079.patch.1d2d6b46833a@nixpkgs.nixlore.dev>
References: <211079@nixpkgs.nixlore.dev> <211079.patch.1d2d6b46833a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211079#discussion_r1083760816
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -61,7 +61,7 @@ stdenv.mkDerivation {
>        "--without-local-dir"
>        "--with-luajit"
>        "--with-lua-prefix=${luajit}"
> -      "--with-python3-command=${python37}/bin/python3"
> +      "--with-python3-command=${python3}/bin/python3"

note this can be `python3.interpreter`. That way it can even be substituted with say pypy.
