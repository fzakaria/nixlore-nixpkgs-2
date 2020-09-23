From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Wed, 23 Sep 2020 11:34:01 +0000
Message-ID: <98541.rc493480731@nixpkgs.nixlore.dev>
In-Reply-To: <98541.patch.3456ef6f300d@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.patch.3456ef6f300d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r493480731
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -41,6 +41,8 @@ in
>  
>    DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
>  
> +  darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };

not sure we should expose this as a package
