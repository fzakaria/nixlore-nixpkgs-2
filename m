From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GNOME Updates
Date: Mon, 15 Nov 2021 05:29:14 +0000
Message-ID: <146078.rc749014203@nixpkgs.nixlore.dev>
In-Reply-To: <146078.patch.9e2114fadef8@nixpkgs.nixlore.dev>
References: <146078@nixpkgs.nixlore.dev> <146078.patch.9e2114fadef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146078#discussion_r749014203
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -31,27 +30,20 @@
> [...]
>      })
> -  ] ++ lib.optionals (stdenv.hostPlatform.isi686) [
> -    # Upstream: https://gitlab.gnome.org/GNOME/tracker/-/issues/332
> -    (fetchpatch {
> -      name = "i686-test.patch";
> -      url = "https://gitlab.gnome.org/GNOME/tracker/-/commit/af707181a2c492a794daec7ce3f3062d67ffd9dc.patch";
> -      sha256 = "sha256-KOdkTy79w3oiQILrPG00UVrv+VBjAk4Y868I8jtifqk=";
> -    })

Upstreamed and part of 3.2.1
