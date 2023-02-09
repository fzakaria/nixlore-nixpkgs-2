From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: Remove the Python 2 dependency
Date: Thu, 09 Feb 2023 14:00:01 +0000
Message-ID: <215412.rc1101500242@nixpkgs.nixlore.dev>
In-Reply-To: <215412.patch.87a20d45bdef@nixpkgs.nixlore.dev>
References: <215412@nixpkgs.nixlore.dev> <215412.patch.87a20d45bdef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215412#discussion_r1101500242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
> @@ -1,10 +1,10 @@
> [...]
> -, bison ? null, flex ? null, python ? null, rsync ? null
> +, bison ? null, flex ? null, rsync ? null
>  , writeTextFile
>  }:
>  
>  assert stdenvNoCC.hostPlatform.isAndroid ->
> -  (flex != null && bison != null && python != null && rsync != null);
> +  (flex != null && bison != null && rsync != null);

```suggestion
```
