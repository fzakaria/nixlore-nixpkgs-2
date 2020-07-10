From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fslint: init at 2.46
Date: Fri, 10 Jul 2020 10:45:21 +0000
Message-ID: <92833.rc452768831@nixpkgs.nixlore.dev>
In-Reply-To: <92833.patch.d9e54749cf11@nixpkgs.nixlore.dev>
References: <92833@nixpkgs.nixlore.dev> <92833.patch.d9e54749cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92833#discussion_r452768831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fslint/default.nix b/pkgs/applications/misc/fslint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp fslint-gui $out/bin/fslint
> +
> +    wrapProgram "$out/bin/fslint" \
> +      --prefix PYTHONPATH : "${pythonEnv.interpreter}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "FSlint is a utility to find and clean various forms of lint on a filesystem.";

Description should not start with the name of the package.
