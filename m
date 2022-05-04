From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdepend: init at 2.10.3
Date: Wed, 04 May 2022 19:24:20 +0000
Message-ID: <170614.rc865205097@nixpkgs.nixlore.dev>
In-Reply-To: <170614.patch.ff4c5643e661@nixpkgs.nixlore.dev>
References: <170614@nixpkgs.nixlore.dev> <170614.patch.ff4c5643e661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170614#discussion_r865205097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pdepend/default.nix b/pkgs/development/php-packages/pdepend/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    longDescription = "
> +      PHP Depend is an adaptation of the established Java
> +      development tool JDepend. This tool shows you the quality
> +      of your design in terms of extensibility, reusability and
> +      maintainability.
> +    ";
> +    maintainers = teams.php.members;
> +    platforms = platforms.all;

That should probably inherit meta from php.
