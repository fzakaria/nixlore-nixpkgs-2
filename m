From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: init at 0.8.0
Date: Sun, 07 May 2023 17:08:04 +0000
Message-ID: <229259.rc1186885541@nixpkgs.nixlore.dev>
In-Reply-To: <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
References: <229259@nixpkgs.nixlore.dev> <229259.patch.9d75d8de5e27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229259#discussion_r1186885541
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37842,6 +37842,8 @@ with pkgs;
>  
>    keymapviz = callPackage ../tools/misc/keymapviz { };
>  
> +  killport = callPackage ../tools/misc/killport { };

```suggestion
  killport = darwin.apple_sdk_11_0.callPackage ../tools/misc/killport { };
```
