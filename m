From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fltk1{3,4}: refactor
Date: Wed, 07 Jul 2021 14:16:29 +0000
Message-ID: <89929.rc665415560@nixpkgs.nixlore.dev>
In-Reply-To: <89929.rc607290742@nixpkgs.nixlore.dev>
References: <89929@nixpkgs.nixlore.dev> <89929.rc607290742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89929#discussion_r665415560
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/generic.nix b/pkgs/development/libraries/fltk/generic.nix
> @@ -0,0 +1,115 @@
> [...]
> +    done
> +  '';
> +
> +  meta = with lib; {
> +    description = "A C++ cross-platform lightweight GUI library";
> +    homepage = "https://www.fltk.org";
> +    platforms = with platforms; linux ++ darwin;
> +    license = licenses.lgpl2;

Clarified it for now, not sure if it makes sense to give them their own license instead? See https://www.fltk.org/COPYING.php.
