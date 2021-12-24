From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Fri, 24 Dec 2021 14:48:12 +0000
Message-ID: <151819.rc775033114@nixpkgs.nixlore.dev>
In-Reply-To: <151819.rc774179039@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.rc774179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r775033114
X-GitHub-Login: fabaff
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

If there is a version constraint then patching it could help.
