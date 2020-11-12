From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Thu, 12 Nov 2020 05:43:19 +0000
Message-ID: <98541.rc521852808@nixpkgs.nixlore.dev>
In-Reply-To: <98541.rc493480731@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev> <98541.rc493480731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#discussion_r521852808
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -41,6 +41,8 @@ in
>  
>    DarwinTools = callPackage ../os-specific/darwin/DarwinTools { };
>  
> +  darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };

I'm in favour of keeping this exposed. And if only it will make debugging easier.
