From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 09:51:28 +0000
Message-ID: <245670.rc1285642457@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.e295e134ff9b@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.e295e134ff9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285642457
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blacken-docs/default.nix b/pkgs/tools/misc/blacken-docs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python3.pkgs.pytestCheckHook
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/adamchainz/blacken-docs";
> +    changelog = "https://github.com/adamchainz/blacken-docs/blob/${src.rev}/CHANGELOG.rst";
> +    description = " Run Black on Python code blocks in documentation files";
> +    license = lib.licenses.mit;

`licenses.mit;`
