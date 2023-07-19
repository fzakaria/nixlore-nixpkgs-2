From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rye: 0.6.0 -> 0.11.0
Date: Wed, 19 Jul 2023 06:07:38 +0000
Message-ID: <244122.rc1267581064@nixpkgs.nixlore.dev>
In-Reply-To: <244122.rc1266716030@nixpkgs.nixlore.dev>
References: <244122@nixpkgs.nixlore.dev> <244122.rc1266716030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244122#discussion_r1267581064
X-GitHub-Login: GaetanLepage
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

> It seems that all the tests now work. I removed the leaveDotGit = true; line and did not have to skip any test !

Well no. While updating to 0.11.0, I was needed to skip the test.
