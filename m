From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fslint: init at 2.46
Date: Sat, 25 Jul 2020 19:08:03 +0000
Message-ID: <92833.rc460434587@nixpkgs.nixlore.dev>
In-Reply-To: <92833.patch.d9e54749cf11@nixpkgs.nixlore.dev>
References: <92833@nixpkgs.nixlore.dev> <92833.patch.d9e54749cf11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92833#discussion_r460434587
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fslint/default.nix b/pkgs/applications/misc/fslint/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    wrapProgram "$out/bin/fslint" \
> +      --prefix PYTHONPATH : "${pythonEnv.interpreter}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "A utility to find and clean various forms of lint on a filesystem.";
> +    homepage = "https://www.pixelbeat.org/fslint/";
> +    license = licenses.gpl2;

`licenses.gpl2` is deprecated, see https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206.
