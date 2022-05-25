From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pls: 4.0.3 -> 5.0.0
Date: Wed, 25 May 2022 21:05:28 +0000
Message-ID: <174515.rc882115225@nixpkgs.nixlore.dev>
In-Reply-To: <174515.rc882103049@nixpkgs.nixlore.dev>
References: <174515@nixpkgs.nixlore.dev> <174515.rc882103049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174515#discussion_r882115225
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pls/default.nix b/pkgs/tools/misc/pls/default.nix
> @@ -2,14 +2,14 @@
> [...]
> -  version = "4.0.3";
> +  version = "5.0.0";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "dhruvkb";
> -    repo = "pls";
> +    repo = pname;

No problem, I removed this change.
