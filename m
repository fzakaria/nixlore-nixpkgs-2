From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fslint: init at 2.46
Date: Sat, 25 Jul 2020 20:02:58 +0000
Message-ID: <92833.rc460441405@nixpkgs.nixlore.dev>
In-Reply-To: <92833.rc460434587@nixpkgs.nixlore.dev>
References: <92833@nixpkgs.nixlore.dev> <92833.rc460434587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92833#discussion_r460441405
X-GitHub-Login: dasj19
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

@sikmir Thanks for review. I have changed the license to fit with the new system
