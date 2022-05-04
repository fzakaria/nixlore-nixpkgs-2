From: "PawelLipski" <PawelLipski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-machete: updates to 3.9.0
Date: Wed, 04 May 2022 13:18:59 +0000
Message-ID: <170646.rc864818270@nixpkgs.nixlore.dev>
In-Reply-To: <170646.rc860036102@nixpkgs.nixlore.dev>
References: <170646@nixpkgs.nixlore.dev> <170646.rc860036102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170646#discussion_r864818270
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

Done, reworked &mdash; pls check now
