From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanovna-saver: 0.5.4 -> 0.6.0
Date: Wed, 29 Mar 2023 12:51:35 +0000
Message-ID: <223068.rc1151895694@nixpkgs.nixlore.dev>
In-Reply-To: <223068.rc1151144551@nixpkgs.nixlore.dev>
References: <223068@nixpkgs.nixlore.dev> <223068.rc1151144551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223068#discussion_r1151895694
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -1,41 +1,38 @@
> [...]
>      cython
>      scipy
> -    pyqt5
> +    pyqt6
>      pyserial
>      numpy
> +    setuptools
> +    setuptools_scm

`setuptools_scm` is an alias for `setuptools-scm` and it looks like `nixpkgs-review` does not allow / does not work with this alias. For some reason, I happened to pick up the alias name instead of the real name.
