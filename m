From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nkdfu: init at 0.1
Date: Sun, 02 Jan 2022 16:58:53 +0000
Message-ID: <150860.rc777232953@nixpkgs.nixlore.dev>
In-Reply-To: <150860.patch.0b728e98b92a@nixpkgs.nixlore.dev>
References: <150860@nixpkgs.nixlore.dev> <150860.patch.0b728e98b92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150860#discussion_r777232953
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7194,6 +7194,8 @@ with pkgs;
>  
>    nkeys = callPackage ../tools/system/nkeys { };
>  
> +  nkdfu = with pythonPackages; toPythonApplication nkdfu;

```suggestion
  nkdfu = with python3Packages; toPythonApplication nkdfu;
```
