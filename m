From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotools: 0.1.10 -> 0.7.0, adopt, cleanup
Date: Fri, 24 Mar 2023 13:28:38 +0000
Message-ID: <222758.rc1147580092@nixpkgs.nixlore.dev>
In-Reply-To: <222758.rc1146961911@nixpkgs.nixlore.dev>
References: <222758@nixpkgs.nixlore.dev> <222758.rc1146961911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222758#discussion_r1147580092
X-GitHub-Login: SuperSandro2000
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

Gitiles can only show the bare minimum information about a git repo and things like commit diffs are behind extra clicks. I just wanted to avoid that people switch back again.
