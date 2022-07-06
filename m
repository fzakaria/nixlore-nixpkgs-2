From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rare: cleanup
Date: Wed, 06 Jul 2022 18:28:37 +0000
Message-ID: <179639.rc915138846@nixpkgs.nixlore.dev>
In-Reply-To: <179639.patch.20f946962596@nixpkgs.nixlore.dev>
References: <179639@nixpkgs.nixlore.dev> <179639.patch.20f946962596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179639#discussion_r915138846
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rare/default.nix b/pkgs/games/rare/default.nix
> @@ -1,41 +1,30 @@
> [...]
> -    pname = "Rare";
> -    sha256 = "sha256-UEvGwWjr4FCsvyFz6Db3VnhVS6MS3FYzYSucumzOoEA=";
> +  src = fetchFromGitHub {
> +    owner = "Dummerle";
> +    repo = "Rare";
> +    rev = version;
> +    sha256 = "sha256-2l8Id+bA5Ugb8+3ioiZ78dUtDusU8cvZEAMhmYBcJFc=";
> +    fetchSubmodules = true;

Is `fetchSubmodules` really necessary?
