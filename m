From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: 5.2.1 -> 5.6, ndpi: 4.2 -> 4.6
Date: Thu, 30 Mar 2023 19:11:25 +0000
Message-ID: <223938.rc1153688521@nixpkgs.nixlore.dev>
In-Reply-To: <223938.patch.31cb9b08409e@nixpkgs.nixlore.dev>
References: <223938@nixpkgs.nixlore.dev> <223938.patch.31cb9b08409e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223938#discussion_r1153688521
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
> @@ -4,51 +4,75 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ntop";
>      repo = "ntopng";
> -    rev = version;
> -    sha256 = "sha256-FeRERSq8F3HEelUCkA6pgNNcP94xrWy6EbJgk+cEdqc=";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-E5/yrCaC406KlBBuy2Cue7PBXaN/kYfCZQyZSCgm9jA=";
> +    leaveDotGit = true;

AFAIK, leaveDotGit isn't reproducible, better not use it in nixpkgs.
