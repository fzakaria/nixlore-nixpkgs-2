From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 09:54:27 +0000
Message-ID: <245670.rc1285645825@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.ba9b639ddd50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285645825
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nbqa/default.nix b/pkgs/tools/misc/nbqa/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/nbQA-dev/nbQA";
> +    changelog = "https://nbqa.readthedocs.io/en/latest/history.html";
> +    description = "Run ruff, isort, pyupgrade, mypy, pylint, flake8, black, blacken-docs, and more on Jupyter Notebooks";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.l0b0 ];

`with maintainers ; [ l0b0 ];`
