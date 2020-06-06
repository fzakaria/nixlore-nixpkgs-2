From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Sat, 06 Jun 2020 17:22:43 +0000
Message-ID: <89408.rc436285568@nixpkgs.nixlore.dev>
In-Reply-To: <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev> <89408.patch.a739d310c1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#discussion_r436285568
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libucl/default.nix b/pkgs/development/libraries/libucl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rev = version;
> +    sha256 = "1h52ldxankyhbbm1qbqz1f2q0j03c1b4mig7343bs3mc6fpm18gf";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  configureFlags = with stdenv.lib;
> +    mapAttrsToList (name: value: strings.enableFeature value name) features;

Beautiful!
