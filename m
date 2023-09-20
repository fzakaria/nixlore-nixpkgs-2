From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktfmt: init at 0.46
Date: Wed, 20 Sep 2023 16:09:00 +0000
Message-ID: <256117.rc1331880463@nixpkgs.nixlore.dev>
In-Reply-To: <256117.r1636033391@nixpkgs.nixlore.dev>
References: <256117@nixpkgs.nixlore.dev> <256117.r1636033391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256117#discussion_r1331880463
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktfmt/default.nix b/pkgs/development/tools/ktfmt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A program that reformats Kotlin source code to comply with the common community standard for Kotlin code conventions.";
> +    homepage = "https://github.com/facebook/ktfmt";
> +    license = licenses.apsl20;
> +    mainProgram = "ktfmt";
> +    maintainers = with maintainers; [ ghostbuster91 ];

please add `meta.platforms`
