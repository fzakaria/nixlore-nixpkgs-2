From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 15:51:08 +0000
Message-ID: <120224.rc619836409@nixpkgs.nixlore.dev>
In-Reply-To: <120224.rc619788220@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.rc619788220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619836409
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -1,35 +1,34 @@
> [...]
>  
>    # This repo has a private submodule "e" which fetchgit cannot handle without failing.
>    src = fetchFromGitHub {
>      owner = "gravitational";
>      repo = "teleport";
>      rev = "v${version}";
> -    sha256 = "sha256-8WEVH+04y1/s9KpBlK/LrgHG7qTpu2LqtanKKdi9N08=";
> +    sha256 = "sha256-LoFTsab+vDHe+uaCxikS0EsU0PGrw/4C9em3uACwJvY=";

Fixed, my bad.
