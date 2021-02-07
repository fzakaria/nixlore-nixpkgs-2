From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 20:50:59 +0000
Message-ID: <112262.rc571691324@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571691324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    source $out/share/dolfin/dolfin.conf
> +    make runtests
> +  '';
> +
> +  meta = {
> +    description = "The FEniCS Problem Solving Environment in Python and C++";
> +    homepage = "https://fenicsproject.org/";
> +    license = lib.licenses.lgpl3;

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
