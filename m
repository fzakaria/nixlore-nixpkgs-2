From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] time-ghc-modules: init at 1.0.0
Date: Thu, 07 Oct 2021 09:39:18 +0000
Message-ID: <140847.rc724018310@nixpkgs.nixlore.dev>
In-Reply-To: <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
References: <140847@nixpkgs.nixlore.dev> <140847.patch.39818a0c2cb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140847#discussion_r724018310
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/time-ghc-modules/default.nix b/pkgs/development/tools/time-ghc-modules/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    owner = "codedownio";
> +    repo = "time-ghc-modules";
> +    rev = version;
> +    sha256 = "sha256:1fa1lz0r8s8q664z4303y3b9jqa6d7wv53bnh7pifj0fm45xqznp";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [makeWrapper];

this should go to `nativeBuildInputs`
