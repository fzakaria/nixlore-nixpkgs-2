From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 12:51:50 +0000
Message-ID: <248184.rc1324466120@nixpkgs.nixlore.dev>
In-Reply-To: <248184.rc1324463752@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev> <248184.rc1324463752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#discussion_r1324466120
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/php/pkgs/composer-local-repo-plugin.nix b/pkgs/build-support/php/pkgs/composer-local-repo-plugin.nix
> @@ -0,0 +1,112 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Composer local repo plugin for Composer";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/nix-community/composer-local-repo-plugin";
> +    maintainers = lib.teams.php.members;

I'll update immediately and add myself only.
