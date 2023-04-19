From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Wed, 19 Apr 2023 17:19:04 +0000
Message-ID: <223282.rc1171640830@nixpkgs.nixlore.dev>
In-Reply-To: <223282.patch.46d395e1df1a@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.patch.46d395e1df1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1171640830
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14393,6 +14393,7 @@ with pkgs;
>    clang_13 = llvmPackages_13.clang;
>    clang_14 = llvmPackages_14.clang;
>    clang_15 = llvmPackages_15.clang;
> +  clang_16 = llvmPackages_15.clang;

```suggestion
  clang_16 = llvmPackages_16.clang;
```
