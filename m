From: "PawelLipski" <PawelLipski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: updates to 3.9.0
Date: Wed, 27 Apr 2022 16:56:37 +0000
Message-ID: <170646.rc860036102@nixpkgs.nixlore.dev>
In-Reply-To: <170646.patch.58fb27e4a11e@nixpkgs.nixlore.dev>
References: <170646@nixpkgs.nixlore.dev> <170646.patch.58fb27e4a11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170646#discussion_r860036102
X-GitHub-Login: PawelLipski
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

Will be needed soon to release another version (3.9.1 or 3.10.0, whatever it's gonna be)
