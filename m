From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Fri, 15 Sep 2023 11:10:51 +0000
Message-ID: <255253.rc1327145695@nixpkgs.nixlore.dev>
In-Reply-To: <255253.rc1327133784@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev> <255253.rc1327133784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#discussion_r1327145695
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/phpbench/default.nix b/pkgs/development/tools/misc/phpbench/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # TODO: Open a PR against https://github.com/phpbench/phpbench
> +  # Missing `composer.lock` from the repository.
> +  composerLock = ./composer.lock;
> +  vendorHash = "sha256-wA1V1jBsNaSYVkMtoUivbZTXHXafvMgEEtccCThTk3o=";
> +
> +  meta = {
> +    description = "Command-line shell and Unix scripting interface for Drupal";
> +    homepage = "https://github.com/drush-ops/drush";

Fixed.
