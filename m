From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Fri, 21 May 2021 19:07:05 +0000
Message-ID: <120699.rc637161138@nixpkgs.nixlore.dev>
In-Reply-To: <120699.rc637036219@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.rc637036219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r637161138
X-GitHub-Login: SuperSandro2000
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

But you want to use it? Well we don't need to add you but putting the maintenance burden on the php team is not nice and it might just break over time because no one fixes it.
