From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: init at 3.4.1
Date: Sat, 16 Sep 2023 11:47:58 +0000
Message-ID: <255255.rc1327951343@nixpkgs.nixlore.dev>
In-Reply-To: <255255.rc1327944608@nixpkgs.nixlore.dev>
References: <255255@nixpkgs.nixlore.dev> <255255.rc1327944608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255255#discussion_r1327951343
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/phpdocumentor/default.nix b/pkgs/development/tools/misc/phpdocumentor/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/phpDocumentor/phpDocumentor/releases/tag/v${finalAttrs.version}";
> +    description = "PHP documentation generator";
> +    homepage = "https://phpdoc.org";

Done.
