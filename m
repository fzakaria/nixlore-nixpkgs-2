From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New python packages
Date: Sun, 08 Aug 2021 03:19:08 +0000
Message-ID: <133075.rc684707197@nixpkgs.nixlore.dev>
In-Reply-To: <133075.rc684705905@nixpkgs.nixlore.dev>
References: <133075@nixpkgs.nixlore.dev> <133075.rc684705905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133075#discussion_r684707197
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dictdiffer/default.nix b/pkgs/development/python-modules/dictdiffer/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytest-pycodestyle
> +    pytest-pydocstyle
> +    pytest-isort
> +    pytest-runner
> +    setuptools-scm
> +    sphinx
> +    tox
> +  ];

also, use pytestCheckHook
