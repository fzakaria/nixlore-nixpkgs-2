From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsh: 4.5.0 -> 4.6.0
Date: Thu, 13 May 2021 18:07:27 +0000
Message-ID: <122745.rc632002787@nixpkgs.nixlore.dev>
In-Reply-To: <122745.rc631404172@nixpkgs.nixlore.dev>
References: <122745@nixpkgs.nixlore.dev> <122745.rc631404172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122745#discussion_r632002787
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
> @@ -6,13 +6,13 @@
> [...]
> +  version = "4.6.0";
>  
>    src = fetchFromGitHub {
>      owner = "trendmicro";
>      repo = "tlsh";
> -    rev = "f2bb7a97cfb0f9418a750ba92c182d1091e6c159";
> -    sha256 = "1kxfhdwqjd4pjdlr1gjh2am8mxpaqmfq7rrxkjfi0mbisl1krkwb";
> +    rev = "b2ff80316a66bbb6f4560df12bdf5d00461f491f";

I didn't do this on purpose, because the tlsh authors sometimes forget to tag their versions.
