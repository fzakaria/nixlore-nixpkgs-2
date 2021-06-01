From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pferd: init at 3.0.1
Date: Tue, 01 Jun 2021 12:39:15 +0000
Message-ID: <125210.rc643063797@nixpkgs.nixlore.dev>
In-Reply-To: <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
References: <125210@nixpkgs.nixlore.dev> <125210.patch.793616b5e65a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125210#discussion_r643063797
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -860,6 +860,8 @@ in
>  
>    metapixel = callPackage ../tools/graphics/metapixel { };
>  
> +  pferd = python3Packages.callPackage ../tools/misc/pferd {};

```suggestion
  pferd = callPackage ../tools/misc/pferd {};
```
