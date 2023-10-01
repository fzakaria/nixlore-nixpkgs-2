From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Sun, 01 Oct 2023 22:42:12 +0000
Message-ID: <258479.rc1342197660@nixpkgs.nixlore.dev>
In-Reply-To: <258479.patch.d01da3846022@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev> <258479.patch.d01da3846022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#discussion_r1342197660
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9961,6 +9961,8 @@ with pkgs;
>  
>    lolcat = callPackage ../tools/misc/lolcat { };
>  
> +  lolcat-rs = callPackage ../tools/misc/lolcat-rs { };

Use the new [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name) format so you don't have to edit this file
