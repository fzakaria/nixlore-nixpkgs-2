From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux_ck: init at 5.12.0
Date: Mon, 05 Jul 2021 23:52:03 +0000
Message-ID: <128897.rc664158722@nixpkgs.nixlore.dev>
In-Reply-To: <128897.patch.a8a70f584e81@nixpkgs.nixlore.dev>
References: <128897@nixpkgs.nixlore.dev> <128897.patch.a8a70f584e81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128897#discussion_r664158722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20850,6 +20850,11 @@ in
>      ];
>    };
>  
> +  linux_ck = callPackage ../os-specific/linux/kernel/linux-ck.nix {
> +    kernelPatches = [
> +    ];

```suggestion
    kernelPatches = [ ];
```
