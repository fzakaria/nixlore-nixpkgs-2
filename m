From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Tue, 14 Feb 2023 23:16:44 +0000
Message-ID: <215728.rc1106476082@nixpkgs.nixlore.dev>
In-Reply-To: <215728.rc1106425252@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev> <215728.rc1106425252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#discussion_r1106476082
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geogram/default.nix b/pkgs/development/libraries/geogram/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  };
> +
> +  outputs = [ "bin" "lib" "dev" "out" ];
> +
> +  cmakeFlags = [
> +    # Triangle has unclear licensing situation
> +    "-DGEOGRAM_WITH_TRIANGLE=OFF"
> +    "-DGEOGRAM_WITH_LEGACY_NUMERICS=OFF"

see above
