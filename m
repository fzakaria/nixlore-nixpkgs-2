From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 05:51:37 +0000
Message-ID: <120930.rc622750857@nixpkgs.nixlore.dev>
In-Reply-To: <120930.rc622674905@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.rc622674905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r622750857
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -1,29 +1,57 @@
> [...]
>  
>    src = fetchFromGitHub {
>      githubBase = "repo.palemoon.org";
>      owner = "MoonchildProductions";
>      repo = "Pale-Moon";
>      rev = "${version}_Release";
> -    sha256 = "1ppdmj816zwccb0l0mgpq14ckdwg785wmqz41wran0nl63fg6i1x";
> +    sha256 = "0pa9j41bbfarwi60a6hxi5vpn52mwgr4p05l98acv4fcs1ccb427";

My nix & associated tools don't generate those new fancy `sha256-` hashes, so I don't know how. :man_shrugging:
