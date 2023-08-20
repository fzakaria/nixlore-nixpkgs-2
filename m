From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmlhint: use buildNpmPackage
Date: Sun, 20 Aug 2023 11:50:15 +0000
Message-ID: <250264.rc1299363573@nixpkgs.nixlore.dev>
In-Reply-To: <250264.patch.ac0c704c64d9@nixpkgs.nixlore.dev>
References: <250264@nixpkgs.nixlore.dev> <250264.patch.ac0c704c64d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250264#discussion_r1299363573
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/htmlhint/default.nix b/pkgs/development/tools/htmlhint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    changelog = "https://github.com/htmlhint/HTMLHint/blob/${src.rev}/CHANGELOG.md";
> +    description = "Static code analysis tool for HTML";
> +    homepage = "https://github.com/htmlhint/HTMLHint";
> +    license = lib.licenses.mit;
> +    mainProgram = "htmlhint";
> +    maintainers = with lib.maintainers; [ ];

@dotlambda would you consider adding yourself as the maintainer?
