From: "wishfort36" <wishfort36@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: unstable-2021-05-20 -> 2.0.20211107
Date: Sat, 25 Dec 2021 19:31:31 +0000
Message-ID: <151360.rc775164379@nixpkgs.nixlore.dev>
In-Reply-To: <151360.rc772957155@nixpkgs.nixlore.dev>
References: <151360@nixpkgs.nixlore.dev> <151360.rc772957155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151360#discussion_r775164379
X-GitHub-Login: wishfort36
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -1,19 +1,19 @@
> [...]
> +  version = "2.0.20211107";
>  
>    src = fetchFromGitHub {
>      owner = "Sweets";
>      repo = "tiramisu";
> -    rev = "e53833d0b5b0ae41ceb7dc434d8e25818fe62291";
> -    sha256 = "sha256-F4oaTOAQQfOkEXeBVbGH+0CHc9v9Ac08GyzHliOdAfc=";
> +    rev = "cdfdec29fd140fa516f2daaad7959c8575ebf91c";

Done. Also set `repo` to `pname` while I was at it.
