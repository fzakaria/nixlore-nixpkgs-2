From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Tue, 18 Jul 2023 12:44:55 +0000
Message-ID: <244122.rc1266716030@nixpkgs.nixlore.dev>
In-Reply-To: <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev> <244122.patch.2b1d01d4553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#discussion_r1266716030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rye/default.nix b/pkgs/development/tools/rye/default.nix
> @@ -10,24 +10,27 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "mitsuhiko";
>      repo = pname;
> -    rev = version;
> +    rev = "refs/tags/${version}";
>      # One of the tests runs git command so we need .git directory there
>      leaveDotGit = true;

Could we just skip the git-dependent test?
