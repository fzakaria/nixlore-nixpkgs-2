From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatweb: init at 0.5.5
Date: Sun, 03 Apr 2022 13:08:37 +0000
Message-ID: <166870.rc841220311@nixpkgs.nixlore.dev>
In-Reply-To: <166870.rc841136384@nixpkgs.nixlore.dev>
References: <166870@nixpkgs.nixlore.dev> <166870.rc841136384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166870#discussion_r841220311
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/whatweb/default.nix b/pkgs/tools/security/whatweb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "urbanadventurer";
> +    repo = "whatweb";
> +    rev = "v${version}";
> +    sha256 = "sha256-HLF55x4C8n8aPO4SI0d6Z9wZe80krtUaGUFmMaYRBIE=";
> +  };
> +
> +  prePatch = ''
> +    substituteInPlace Makefile --replace "/usr/lib" "$out"

But why is `/usr/local` used in the first place and also only used for macOS?
