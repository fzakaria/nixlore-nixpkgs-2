From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wizer: init at 1.4.0
Date: Mon, 01 Aug 2022 17:42:09 +0000
Message-ID: <184597.rc934768669@nixpkgs.nixlore.dev>
In-Reply-To: <184597.patch.5785a37cc1d8@nixpkgs.nixlore.dev>
References: <184597@nixpkgs.nixlore.dev> <184597.patch.5785a37cc1d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184597#discussion_r934768669
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35751,6 +35751,8 @@ with pkgs;
>  
>    with-shell = callPackage ../applications/misc/with-shell { };
>  
> +  wizer = callPackage ../development/tools/wizer { };

This will fix the `x86_64-darwin` build.

```suggestion
  wizer = darwin.apple_sdk_11_0.callPackage ../development/tools/wizer { };
```
