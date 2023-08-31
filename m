From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vsc-leetcode-cli: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:26:56 +0000
Message-ID: <252441.rc1311813410@nixpkgs.nixlore.dev>
In-Reply-To: <252441.patch.72ed25bfb71c@nixpkgs.nixlore.dev>
References: <252441@nixpkgs.nixlore.dev> <252441.patch.72ed25bfb71c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252441#discussion_r1311813410
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36397,6 +36397,8 @@ with pkgs;
>  
>    vpcs = callPackage ../applications/virtualization/vpcs { };
>  
> +  vsc-leetcode-cli = callPackage ../applications/misc/vsc-leetcode-cli { };

```suggestion
  vsc-leetcode-cli = callPackage ../tools/misc/vsc-leetcode-cli { };
```
because it's a CLI tool
