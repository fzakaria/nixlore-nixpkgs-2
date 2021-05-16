From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 16 May 2021 23:34:26 +0000
Message-ID: <112262.rc633154943@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc571553434@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc571553434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r633154943
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "A domain-specific language for finite element variational forms";
> +    homepage = "https://fenicsproject.org/";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.lgpl3;

`lgpl3Only` I believe. i may be wrong. Check [here](https://github.com/FEniCS/ufl/blo/3cdfb8acfeeb5404804e12a304b65f58c51d822c/COPYING#L75).
