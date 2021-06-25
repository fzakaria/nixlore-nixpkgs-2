From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: init at 0.13.0
Date: Fri, 25 Jun 2021 17:11:39 +0000
Message-ID: <128103.rc658917399@nixpkgs.nixlore.dev>
In-Reply-To: <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
References: <128103@nixpkgs.nixlore.dev> <128103.patch.5b3b8145bc25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128103#discussion_r658917399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "odin-lang";
> +    repo = "Odin";
> +    rev = "v${version}";
> +    sha256 = "xMRoFCFRYAAWI3ia2iX3pmPnZdthrOZ3CIAi7OlS/8A=";
> +    leaveDotGit = true;

It would be preferable to remove the .git directory and patch the version number manually in.
