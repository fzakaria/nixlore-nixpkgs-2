From: "jordanisaacs" <jordanisaacs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aoc-cli: init at 0.11.0
Date: Mon, 05 Dec 2022 03:22:45 +0000
Message-ID: <204187.rc1039110818@nixpkgs.nixlore.dev>
In-Reply-To: <204187.rc1038978686@nixpkgs.nixlore.dev>
References: <204187@nixpkgs.nixlore.dev> <204187.rc1038978686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204187#discussion_r1039110818
X-GitHub-Login: jordanisaacs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3365,6 +3365,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  aoc-cli = callPackage ../tools/misc/aoc-cli { 
> +    inherit (darwin.apple_sdk.frameworks) Security;

Are you looking for `Security = darwin.apple_sdk.frameworks.Security`? Not really following what I am supposed to do from the thread.
