From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 08:51:44 +0000
Message-ID: <98093.rc506894316@nixpkgs.nixlore.dev>
In-Reply-To: <98093.rc506865717@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.rc506865717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506894316
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/portmod/default.nix b/pkgs/games/portmod/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  };
> +
> +  bin-programs = [
> +    bubblewrap
> +    git
> +    python3Packages.virtualenv
> +    (callPackage ./tes3cmd.nix { })
> +    (callPackage ./tr-patcher.nix { })

Should I put them into different folder, or should I import call the file that are in the portmod subdir ?
