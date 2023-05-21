From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] opensmalltalk-vm: init at 202206021410
Date: Sun, 21 May 2023 14:42:20 +0000
Message-ID: <215158.rc1199779245@nixpkgs.nixlore.dev>
In-Reply-To: <215158.rc1199724366@nixpkgs.nixlore.dev>
References: <215158@nixpkgs.nixlore.dev> <215158.rc1199724366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215158#discussion_r1199779245
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16352,7 +16352,10 @@ with pkgs;
>  
>    ograc = callPackage ../development/tools/rust/ograc { };
>  
> +  opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };

How do you recommend flattening the set? Should I prefix `opensmalltalk-vm-` to each name, or leave them as `squeak-cog-spur`, etc.? I prefer prefixing or not flattening, so that these packages are grouped in some way.
