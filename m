From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 9.0.1 -> 11.1.0
Date: Sun, 30 Jul 2023 15:36:07 +0000
Message-ID: <246200.rc1278583737@nixpkgs.nixlore.dev>
In-Reply-To: <246200.patch.88b279703804@nixpkgs.nixlore.dev>
References: <246200@nixpkgs.nixlore.dev> <246200.patch.88b279703804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246200#discussion_r1278583737
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -1,13 +1,16 @@
> [...]
>      owner = "xtensor-stack";
>      repo = "xsimd";
>      rev = version;
> -    sha256 = "sha256-onALN6agtrHWigtFlCeefD9CiRZI4Y690XTzy2UDnrk=";
> +    sha256 = "sha256-l6IRzndjb95hIcFCCm8zmlNHWtKduqy2t/oml/9Xp+w=";
>    };
> +  patches = [
> +    ./fix-exp10-darwin.patch

Missing patch
