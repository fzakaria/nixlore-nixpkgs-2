From: "harwiltz" <harwiltz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Thu, 23 Dec 2021 01:54:52 +0000
Message-ID: <151819.rc774269211@nixpkgs.nixlore.dev>
In-Reply-To: <151819.rc774179039@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.rc774179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r774269211
X-GitHub-Login: harwiltz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    jax
> +    jaxlib
> +  ];
> +
> +  # Test uses unsupported pytest

Yeah I believe so, Nix complained about it being deprecated if I remember correctly. I'll take another look.
