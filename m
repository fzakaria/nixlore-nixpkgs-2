From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Mon, 04 Jul 2022 11:05:35 +0000
Message-ID: <179187.rc912892621@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r912892621
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -1,72 +1,79 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "EventStore";
>      repo = "EventStore";
>      rev = "oss-v${version}";
> -    sha256 = "021m610gzmrp2drywl1q3y6xxpy4qayn580d855ag952z9s6w9nj";
> +    sha256 = "sha256-uUDjTGCiQgXmvOUsujIA0JkGQGuw9U4zLKDP1WIFq1o=";
> +    leaveDotGit = true;

Why do we need this?
