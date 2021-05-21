From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Fri, 21 May 2021 19:33:10 +0000
Message-ID: <120699.rc637178705@nixpkgs.nixlore.dev>
In-Reply-To: <120699.rc637036219@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.rc637036219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r637178705
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    ./configure --enable-snuffleupagus
> +  '';
> +
> +  meta = with lib; {
> +    description = "Security module for php7 and php8 - Killing bugclasses and virtual-patching the rest!";
> +    license = licenses.lgpl3Only;
> +    homepage = "https://github.com/jvoisin/snuffleupagus";
> +    maintainers = teams.php.members;

@SuperSandro2000 Yes that's a fair point, is there a way to add an organisation as a maintainer?
