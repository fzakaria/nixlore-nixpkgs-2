From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grapejuice: 3.40.14 -> 3.60.14
Date: Sun, 08 Aug 2021 04:41:56 +0000
Message-ID: <132954.rc684713813@nixpkgs.nixlore.dev>
In-Reply-To: <132954.rc684713594@nixpkgs.nixlore.dev>
References: <132954@nixpkgs.nixlore.dev> <132954.rc684713594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132954#discussion_r684713813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
> @@ -15,13 +15,13 @@
> [...]
> +  version = "3.60.14";
>  
>    src = fetchFromGitLab {
>      owner = "BrinkerVII";
>      repo = "grapejuice";
> -    rev = "v${version}";
> -    sha256 = "1bmkkmi1gx5kc39cjnz5bzwqaicxs0zb6bcv4iny9qccbqf3icrd";
> +    rev = "8a86aa31444f6afa97e4ab4cc2c651b1243b8349";

upstream forgets to tag their releases and they dont have issues enabled.
