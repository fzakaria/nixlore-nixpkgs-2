From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: updates to 3.9.0
Date: Wed, 04 May 2022 11:58:58 +0000
Message-ID: <170646.rc864747613@nixpkgs.nixlore.dev>
In-Reply-To: <170646.rc860036102@nixpkgs.nixlore.dev>
References: <170646@nixpkgs.nixlore.dev> <170646.rc860036102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170646#discussion_r864747613
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -21,7 +22,7 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  checkInputs = [ git ];
> +  checkInputs = [ git pytest ];

in nixpkgs we usually use `pytestCheckHook` so that the tests are run automatically without having to manually do them in checkPhase
