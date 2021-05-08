From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.12 -> 0.0.16
Date: Sat, 08 May 2021 17:54:23 +0000
Message-ID: <122140.rc628777963@nixpkgs.nixlore.dev>
In-Reply-To: <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
References: <122140@nixpkgs.nixlore.dev> <122140.patch.f4b90cf6d0bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122140#discussion_r628777963
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25863,7 +25863,7 @@ in
>  
>    rootlesskit = callPackage ../tools/virtualization/rootlesskit {};
>  
> -  rpcs3 = libsForQt514.callPackage ../misc/emulators/rpcs3 { };
> +  rpcs3 = libsForQt515.callPackage ../misc/emulators/rpcs3 { };

```suggestion
  rpcs3 = libsForQt5.callPackage ../misc/emulators/rpcs3 { };
```
