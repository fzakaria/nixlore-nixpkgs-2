From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.50.0 -> 0.51.2
Date: Tue, 20 Sep 2022 02:58:40 +0000
Message-ID: <191958.rc974841303@nixpkgs.nixlore.dev>
In-Reply-To: <191958.rc974706698@nixpkgs.nixlore.dev>
References: <191958@nixpkgs.nixlore.dev> <191958.rc974706698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191958#discussion_r974841303
X-GitHub-Login: redvers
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

The information you seek is in lib/CMakeLists.txt

https://github.com/ponylang/ponyc/blob/0e144cd6dd621a1434a21dc6d0dbeda2e5e35342/lib/CMakeLists.txt#L33-L36

The values are hard-coded into the build-system.
