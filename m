From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 19 Jan 2022 13:53:06 +0000
Message-ID: <120479.rc787765666@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.6ab6d7f9f66e@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.6ab6d7f9f66e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r787765666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cloup/default.nix b/pkgs/development/python-modules/cloup/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/janLuke/cloup";
> +    description = "Click extended with option groups, constraints, aliases, help themes +";
> +    longDescription = ''
> +      Enriches Click with option groups, constraints, command aliases, help sections for subcommands, themes for --help and other stuff.
> +    '';
> +    license = licenses.bsd3;

Missing maintainer.
