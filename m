From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pythonPackages.aiometer
Date: Sun, 10 Sep 2023 22:18:36 +0000
Message-ID: <250486.rc1320873284@nixpkgs.nixlore.dev>
In-Reply-To: <250486.r1618926841@nixpkgs.nixlore.dev>
References: <250486@nixpkgs.nixlore.dev> <250486.r1618926841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250486#discussion_r1320873284
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiometer/default.nix b/pkgs/development/python-modules/aiometer/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonImportsCheck = [ "aiometer" ];
> +
> +  meta = with lib; {
> +    description = "A Python concurrency scheduling library, compatible with asyncio and trio";
> +    homepage = "https://github.com/florimondmanca/aiometer";
> +    changelog = "https://github.com/florimondmanca/aiometer/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ gwg313 ];

Seems like `gwg313` is not defined in `maintainers/maintainer-list.nix`. Please add yourself in a separate commit titled `maintainers: add gwg313`, preceeding the aiometer commit.
See https://github.com/NixOS/nixpkgs/tree/master/maintainers#individual-maintainer-list
