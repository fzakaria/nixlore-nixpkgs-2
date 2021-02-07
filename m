From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 20:50:46 +0000
Message-ID: <112262.rc571691298@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.c1337d7db3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571691298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dijitso/default.nix b/pkgs/development/python-modules/dijitso/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "Distributed just-in-time shared library building";
> +    homepage = "https://fenicsproject.org/";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.lgpl3;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
