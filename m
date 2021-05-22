From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Sat, 22 May 2021 09:35:40 +0000
Message-ID: <120699.rc637380883@nixpkgs.nixlore.dev>
In-Reply-To: <120699.rc637036219@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.rc637036219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r637380883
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

@aanderse. I've added the head of the company: @zupo as the maintainer because he was already in the maintainers list.
It's `niteoweb` that will be using this, I just packaged `snuffleupagus` for them but won't be using it personally.
