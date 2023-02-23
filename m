From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubi_reader: init at 0.8.5
Date: Thu, 23 Feb 2023 23:09:26 +0000
Message-ID: <217917.rc1116341499@nixpkgs.nixlore.dev>
In-Reply-To: <217917.patch.847cae697f4c@nixpkgs.nixlore.dev>
References: <217917@nixpkgs.nixlore.dev> <217917.patch.847cae697f4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217917#discussion_r1116341499
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12911,6 +12911,8 @@ with pkgs;
>  
>    ubidump = python3Packages.callPackage ../tools/filesystems/ubidump { };
>  
> +  ubi_reader = python3Packages.callPackage ../tools/filesystems/ubi_reader { };

```suggestion
  ubi_reader = callPackage ../tools/filesystems/ubi_reader { };
```
