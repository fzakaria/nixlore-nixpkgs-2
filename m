From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.superqt: 0.3.3 -> 0.3.5
Date: Fri, 19 Aug 2022 08:05:23 +0000
Message-ID: <187268.rc949916030@nixpkgs.nixlore.dev>
In-Reply-To: <187268.patch.c813975ef519@nixpkgs.nixlore.dev>
References: <187268@nixpkgs.nixlore.dev> <187268.patch.c813975ef519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187268#discussion_r949916030
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/superqt/default.nix b/pkgs/development/python-modules/superqt/default.nix
> @@ -7,23 +7,34 @@
> [...]
> -    sha256 = "sha256-Ns3AFUL0BReIwTHfrlfXr/2GLtLvT7hfSjjh+r7btcY=";
> +    sha256 = "sha256-nKNFV/mzdugQ+UJ/qB0SkCSm5vEpvI/tgHYKJr6NEyg=";
>    };
>    format = "pyproject";
> +
>    nativeBuildInputs = [ setuptools-scm ];
> -  propagatedBuildInputs = [ pyqt5 qtpy typing-extensions ];
> -  checkInputs = [ pytestCheckHook pytest ];

Maybe we keep `pytestCheckHook`, that'd remind us to occasionally test if `doCheck = true` still segfaults
