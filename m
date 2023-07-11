From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.snuffleupagus: 0.7.0 -> 0.9.0
Date: Tue, 11 Jul 2023 22:45:01 +0000
Message-ID: <242918.rc1260356908@nixpkgs.nixlore.dev>
In-Reply-To: <242918.rc1260348789@nixpkgs.nixlore.dev>
References: <242918@nixpkgs.nixlore.dev> <242918.rc1260348789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242918#discussion_r1260356908
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
> @@ -42,10 +41,10 @@ buildPecl rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      description = "Security module for php7 and php8 - Killing bugclasses and virtual-patching the rest!";
> -    license = licenses.lgpl3Only;
>      homepage = "https://github.com/jvoisin/snuffleupagus";
> -    maintainers = teams.php.members ++ [ maintainers.zupo ];
> +    license = lib.licenses.lgpl3Only;
> +    maintainers = lib.teams.php.members;

They approved the previous PR. Also https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+involves%3Azupo+is%3Aclosed+sort%3Aupdated-desc+
Either way, the polite thing is to ask.
