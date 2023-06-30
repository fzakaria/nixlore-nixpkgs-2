From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.litemapy: init at 0.7.2b0, python3Packages.nbtlib: init at 2.0.4
Date: Fri, 30 Jun 2023 15:35:06 +0000
Message-ID: <240742.rc1248005995@nixpkgs.nixlore.dev>
In-Reply-To: <240742.patch.3afa21632fd5@nixpkgs.nixlore.dev>
References: <240742@nixpkgs.nixlore.dev> <240742.patch.3afa21632fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240742#discussion_r1248005995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbtlib/default.nix b/pkgs/development/python-modules/nbtlib/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +  ];
> +
> +  prePatch = ''

this should go before `nativeBuildInputs`
