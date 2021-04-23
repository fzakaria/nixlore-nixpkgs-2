From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Fri, 23 Apr 2021 07:37:35 +0000
Message-ID: <120009.rc619006066@nixpkgs.nixlore.dev>
In-Reply-To: <120009.rc619002604@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.rc619002604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r619006066
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/intbitset/default.nix b/pkgs/development/python-modules/intbitset/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    sha256 = "44bca80b8cc702d5a56f0686f2bb5e028ab4d0c2c1761941589d46b7fa2c701c";
> +  };
> +
> +  patches = [
> +    # fixes compilation on aarch64 and determinism (uses -march=core2 and
> +    # -mtune=native)
> +    ./remove-impure-tuning.diff

No need to make it a real patch, but I think the convention still is to give it the extension `.patch`.
