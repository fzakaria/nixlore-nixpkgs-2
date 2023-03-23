From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.1.10 -> 0.7.0, adopt, cleanup
Date: Thu, 23 Mar 2023 23:05:10 +0000
Message-ID: <222758.rc1146961911@nixpkgs.nixlore.dev>
In-Reply-To: <222758.patch.298c17f273ab@nixpkgs.nixlore.dev>
References: <222758@nixpkgs.nixlore.dev> <222758.patch.298c17f273ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222758#discussion_r1146961911
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gotools/default.nix b/pkgs/development/tools/gotools/default.nix
> @@ -1,60 +1,40 @@
> [...]
>  
>  buildGoModule rec {
>    pname = "gotools";
> -  version = "0.1.10";
> +  version = "0.7.0";
>  
> -  src = fetchgit {
> +  # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is to basic to browse

What do you mean by "UI is to basic to browse"? I feel there's a typo here.
