From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird: refactor
Date: Sat, 10 Sep 2022 17:42:39 +0000
Message-ID: <189495.rc967682988@nixpkgs.nixlore.dev>
In-Reply-To: <189495.patch.dd9923c102f2@nixpkgs.nixlore.dev>
References: <189495@nixpkgs.nixlore.dev> <189495.patch.dd9923c102f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189495#discussion_r967682988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/4.nix b/pkgs/servers/firebird/4.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  buildInputs = [
> +    icu
> +    libedit
> +    libtomcrypt
> +    libtommath
> +    unzip

You are this not goes into nativeBuildInputs
