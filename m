From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Mon, 26 Apr 2021 08:31:00 +0000
Message-ID: <120699.rc620081983@nixpkgs.nixlore.dev>
In-Reply-To: <120699.rc620079520@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.rc620079520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r620081983
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "jvoisin";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1la6wa9xznc110b7isiy502x71mkvhisq6m8llhczpq4rs4nbcw2";
> +  };
> +
> +  buildInputs = [
> +    pcre2

It has to be part of the arguments at the top of this file as well, it's defined in the file php-packages.nix
