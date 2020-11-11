From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archi: init at 4.7.1
Date: Wed, 11 Nov 2020 08:49:37 +0000
Message-ID: <103355.rc521204324@nixpkgs.nixlore.dev>
In-Reply-To: <103355.patch.5544e4248cb2@nixpkgs.nixlore.dev>
References: <103355@nixpkgs.nixlore.dev> <103355.patch.5544e4248cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103355#discussion_r521204324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -688,6 +688,8 @@ in
>      inherit (darwin.apple_sdk.frameworks) Carbon Cocoa Kernel;
>    };
>  
> +  Archi = callPackage ../tools/misc/Archi { };

```suggestion
  archi = callPackage ../tools/misc/archi { };
```

Names must be lowercased at the beginning.
