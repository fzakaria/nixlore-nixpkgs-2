From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nbqa: init at 1.7.0
Date: Mon, 07 Aug 2023 09:51:10 +0000
Message-ID: <245670.rc1285642106@nixpkgs.nixlore.dev>
In-Reply-To: <245670.patch.e295e134ff9b@nixpkgs.nixlore.dev>
References: <245670@nixpkgs.nixlore.dev> <245670.patch.e295e134ff9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245670#discussion_r1285642106
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/blacken-docs/default.nix b/pkgs/tools/misc/blacken-docs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    black
> +    python3.pkgs.pytestCheckHook
> +  ];
> +
> +  meta = {

`with lib;`
