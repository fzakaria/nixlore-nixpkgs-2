From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Mon, 19 Sep 2022 21:31:38 +0000
Message-ID: <191958.rc974706698@nixpkgs.nixlore.dev>
In-Reply-To: <191958.patch.84116f6fe4c5@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.patch.84116f6fe4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r974706698
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -3,22 +3,22 @@
> [...]
>    };
>  
>    ponygbenchmark = fetchFromGitHub {
>      owner = "google";
>      repo = "benchmark";
> -    rev = "v1.5.4";
> -    sha256 = "1dbjdjzkpbsq3jl9ksyg8mw759vkac8qzq1557m73ldnavbhz48x";
> +    rev = "v1.5.6";

I lack context here, so bear with me.
google-benchmark is at [v1.7.0](https://github.com/google/benchmark/releases/tag/v1.7.0).
Is there a particular reason for this version?
Is there a reason google-benchmark package is not part of nixpkgs?
In case ponyc needs to be tied to a specific version would be nice to document from where this information comes from, file + exact line and relevant comment.
