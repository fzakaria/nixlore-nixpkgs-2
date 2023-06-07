From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard 3.1.4 -> 3.2.5
Date: Wed, 07 Jun 2023 19:55:25 +0000
Message-ID: <236069.rc1222091176@nixpkgs.nixlore.dev>
In-Reply-To: <236069.rc1221976048@nixpkgs.nixlore.dev>
References: <236069@nixpkgs.nixlore.dev> <236069.rc1221976048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236069#discussion_r1222091176
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-keyboard/default.nix b/pkgs/os-specific/linux/tuxedo-keyboard/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "3.2.5";
>  
>    src = fetchFromGitHub {
>      owner = "tuxedocomputers";
>      repo = "tuxedo-keyboard";
>      rev = "v${version}";
> -    sha256 = "h6+br+JPEItym83MaVt+xo6o/zMtTv8+wsBoTeYa2AM=";
> +    sha256 = "sha256-pSGshUyim06Sqkp5QFzhUjeIz/N3aORvVt6DEyzQLaU=";

Find some discussions here: https://github.com/NixOS/rfcs/pull/131
Some others here: https://github.com/NixOS/nix/pull/7690
While there is no official url where you can find all the best practices rules, I invite you to check the merged PR where many committers are asking the same thing to contributors.
