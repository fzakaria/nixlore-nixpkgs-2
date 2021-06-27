From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Sun, 27 Jun 2021 03:55:53 +0000
Message-ID: <127863.rc659257610@nixpkgs.nixlore.dev>
In-Reply-To: <127863.rc657842334@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev> <127863.rc657842334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r659257610
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qmk/default.nix b/pkgs/tools/misc/qmk/default.nix
> @@ -3,38 +3,59 @@
> [...]
> -  ];
> -
>    nativeBuildInputs = with python3.pkgs; [
> +    flake8
> +    nose2
> +    pep8-naming
>      setuptools-scm
> +    yapf

A local patch? I am not so sure we should do it if the upstream didn't.
