From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sun, 16 Aug 2020 17:17:57 +0000
Message-ID: <94537.rc471136586@nixpkgs.nixlore.dev>
In-Reply-To: <94537.rc471035643@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev> <94537.rc471035643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#discussion_r471136586
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspread/default.nix b/pkgs/development/python-modules/pyspread/default.nix
> @@ -1,56 +1,67 @@
> [...]
> -, pygtk
> +{ lib
> +, pythonFull
> +, pyspread-unwrapped
>  , makeDesktopItem
> +, extraPythonDependencies ? []
> +# Former version: [ matplotlib pycairo python-gnupg xlrd xlwt pyenchant basemap ]
> +# requirements.txt optional: [ matplotlib pyenchant pip ]

I have it removed, and would write a NixOS module to make it easier to add custom dependencies if I have time.
