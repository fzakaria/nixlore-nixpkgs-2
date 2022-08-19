From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.amarna: init at 0.1.2
Date: Fri, 19 Aug 2022 16:46:09 +0000
Message-ID: <186305.rc950386074@nixpkgs.nixlore.dev>
In-Reply-To: <186305.rc950372263@nixpkgs.nixlore.dev>
References: <186305@nixpkgs.nixlore.dev> <186305.rc950372263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186305#discussion_r950386074
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amarna/default.nix b/pkgs/development/python-modules/amarna/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    lark
> +    pydot
> +  ];
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "amarna" ];
> +
> +  meta = with lib; {
> +    description = "Amarna is a static-analyzer and linter for the Cairo programming language.";

You can import `amarna` to reuse it elsewhere and build on the top of it. It is not only a linter, but provides API for static analysis.
