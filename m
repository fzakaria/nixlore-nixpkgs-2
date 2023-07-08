From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.inotify: update platforms
Date: Sat, 08 Jul 2023 01:50:17 +0000
Message-ID: <242134.rc1256740721@nixpkgs.nixlore.dev>
In-Reply-To: <242134.rc1256493369@nixpkgs.nixlore.dev>
References: <242134@nixpkgs.nixlore.dev> <242134.rc1256493369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242134#discussion_r1256740721
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/inotify/default.nix b/pkgs/development/php-packages/inotify/default.nix
> @@ -11,11 +10,11 @@ buildPecl {
> [...]
> +  meta = {
>      description = "Inotify bindings for PHP";
> -    license = licenses.php301;
>      homepage = "https://github.com/arnaud-lb/php-inotify";
> -    maintainers = teams.php.members;
> +    license = lib.licenses.php301;
> +    maintainers = lib.teams.php.members;
> +    platforms = [ "aarch64-linux" "i686-linux" "x86_64-linux" ];

Fixed.
