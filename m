From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.grumphp: init at 1.8.1
Date: Mon, 28 Feb 2022 08:47:40 +0000
Message-ID: <159666.rc815681427@nixpkgs.nixlore.dev>
In-Reply-To: <159666.rc815623762@nixpkgs.nixlore.dev>
References: <159666@nixpkgs.nixlore.dev> <159666.rc815623762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159666#discussion_r815681427
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/grumphp/default.nix b/pkgs/development/php-packages/grumphp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A PHP code-quality tool";
> +    homepage = "https://github.com/phpro/grumphp";
> +    license = licenses.mit;
> +    maintainers = teams.php.members;

I also fixed the conflicting issue with `master` branch.
