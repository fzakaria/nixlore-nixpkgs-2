From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.phalcon: init at 5.3.0
Date: Fri, 08 Sep 2023 15:27:50 +0000
Message-ID: <254026.rc1320015923@nixpkgs.nixlore.dev>
In-Reply-To: <254026.patch.e57f9b53d7a1@nixpkgs.nixlore.dev>
References: <254026@nixpkgs.nixlore.dev> <254026.patch.e57f9b53d7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254026#discussion_r1320015923
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phalcon/default.nix b/pkgs/development/php-packages/phalcon/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  sourceRoot = "${src.name}/build/phalcon";
> +
> +  meta = with lib; {
> +    description = "Phalcon is a full stack PHP framework offering low resource consumption and high performance.";
> +    license = licenses.bsd3;
> +    homepage = "https://phalcon.io";
> +    maintainers = teams.php.members;

Consider adding yourself as maintainer (please correct your username if needed)
```suggestion
    maintainers = teams.php.members ++ [ maintainers.krzaczek ]; 
```
