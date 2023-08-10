From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catch2_3 3.3.2 -> 3.4.0
Date: Thu, 10 Aug 2023 11:34:58 +0000
Message-ID: <248096.rc1289988330@nixpkgs.nixlore.dev>
In-Reply-To: <248096.rc1288854265@nixpkgs.nixlore.dev>
References: <248096@nixpkgs.nixlore.dev> <248096.rc1288854265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248096#discussion_r1289988330
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catch2/3.nix b/pkgs/development/libraries/catch2/3.nix
> @@ -7,13 +7,13 @@
> [...]
> +  version = "3.4.0";
>  
>    src = fetchFromGitHub {
>      owner = "catchorg";
>      repo = "Catch2";
>      rev = "v${version}";
> -    hash = "sha256-t/4iCrzPeDZNNlgibVqx5rhe+d3lXwm1GmBMDDId0VQ=";
> +    hash = "sha256-EikouBS3VxcxbHGvab0rQzh2Q7oHam7BbniCv7LfrLs=";

I have no idea how we should compute them. Usually, I'll just increment a random number inside the old, and start the build. 
build tools will then fail and give me the right one :)

I'll re-run nixpkgs-review.
