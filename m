From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 21:03:57 +0000
Message-ID: <112262.rc571695654@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc571691298@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc571691298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571695654
X-GitHub-Login: ravenjoad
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

I'm not sure if I should add myself, because this package originally had no maintainers, and I don't think I am qualified enough to handle maintenance of this package. I made this PR because I need the dolfin library for another PR I have open, so I split these modules apart. I have no real idea how they fit together.
