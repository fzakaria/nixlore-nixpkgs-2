From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htpdate 1.2.2 -> 1.3.1
Date: Mon, 10 Jan 2022 11:17:30 +0000
Message-ID: <153875.rc781104145@nixpkgs.nixlore.dev>
In-Reply-To: <153875.rc781101529@nixpkgs.nixlore.dev>
References: <153875@nixpkgs.nixlore.dev> <153875.rc781101529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153875#discussion_r781104145
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/htpdate/default.nix b/pkgs/tools/networking/htpdate/default.nix
> @@ -1,26 +1,26 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.vervest.org/htp/archive/c/${pname}-${version}.tar.xz";
> -    sha256 = "0mgr350qwgzrdrwkb9kaj6z7l6hn6a2pwh7sacqvnal5fyc9a7sz";
> +  src = fetchFromGitHub {
> +    owner = "twekkel";
> +    repo = pname;
> +    rev = "v1.3.1";

Alright. So this is the first time I contribute to a public community project, how should I proceed ? 
Fix, rebase and force push so that there is only one commit in the final log or fix, commit and do nothing so that the history is going to make sense ?
