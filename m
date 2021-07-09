From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: override requirements
Date: Fri, 09 Jul 2021 10:47:16 +0000
Message-ID: <129169.rc666857882@nixpkgs.nixlore.dev>
In-Reply-To: <129169.rc666565376@nixpkgs.nixlore.dev>
References: <129169@nixpkgs.nixlore.dev> <129169.rc666565376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129169#discussion_r666857882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gitlint/default.nix b/pkgs/tools/misc/gitlint/default.nix
> @@ -35,10 +66,10 @@ buildPythonApplication rec {
>      gitMinimal
>    ];
>  
> -  meta = {
> +  meta = with lib; {
>      description = "Linting for your git commit messages";
>      homepage = "http://jorisroovers.github.io/gitlint";

Updated, thanks.
