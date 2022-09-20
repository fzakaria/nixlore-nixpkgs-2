From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 08:52:24 +0000
Message-ID: <191958.rc975070037@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974706698@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974706698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r975070037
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

> You can use the hardcoded version, but then add a comment to point to source of package version. (As you just told me.)
Also, as the package has inner dependencies, it will require an update script to be upgrade-able by bot. So, it is desirable to test a general package because of this. I understand you have made an attempt, but if it is possible to package package in isolation, it makes the upgrade process easier (no need for special upgrade script).
