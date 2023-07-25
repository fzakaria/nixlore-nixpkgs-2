From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blisp: init at unstable-2023-06-03
Date: Tue, 25 Jul 2023 11:06:23 +0000
Message-ID: <244979.rc1273371118@nixpkgs.nixlore.dev>
In-Reply-To: <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
References: <244979@nixpkgs.nixlore.dev> <244979.patch.87b9b9f5729d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244979#discussion_r1273371118
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/blisp/default.nix b/pkgs/development/embedded/blisp/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    repo = "blisp";
> +    rev = "048a72408218788d519a87bcdfb23bcf9ed91a84";
> +    hash = "sha256-hipJrr0D4uEN2hk8ooXeg0gv0X3w4U9ReXbC4oPEPwI=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  cmakeFlags = [

Move this after `buildInputs`.
