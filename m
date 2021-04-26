From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.snuffleupagus: init at 0.7.0
Date: Mon, 26 Apr 2021 08:27:45 +0000
Message-ID: <120699.rc620079520@nixpkgs.nixlore.dev>
In-Reply-To: <120699.patch.52248df095bd@nixpkgs.nixlore.dev>
References: <120699@nixpkgs.nixlore.dev> <120699.patch.52248df095bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120699#discussion_r620079520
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

You probably want to use `pcre'` instead, then it's either `pcre` or `pcre2` depending on PHP version.
