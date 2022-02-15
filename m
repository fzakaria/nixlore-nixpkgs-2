From: "PawelLipski" <PawelLipski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: updates to 3.7.2
Date: Tue, 15 Feb 2022 21:46:04 +0000
Message-ID: <160223.rc807342536@nixpkgs.nixlore.dev>
In-Reply-To: <160223.patch.43feb0f89896@nixpkgs.nixlore.dev>
References: <160223@nixpkgs.nixlore.dev> <160223.patch.43feb0f89896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160223#discussion_r807342536
X-GitHub-Login: PawelLipski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-machete/default.nix b/pkgs/applications/version-management/git-and-tools/git-machete/default.nix
> @@ -22,19 +22,37 @@ buildPythonApplication rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> -  checkInputs = [ git stestr ];
> +  checkInputs = [ git pytest ];
>  
> +  ### Maybe not needed at all? since `python setup.py test` is executed anyway?

🤔  @blitz
