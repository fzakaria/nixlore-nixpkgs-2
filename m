From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Sun, 09 May 2021 08:45:58 +0000
Message-ID: <121373.rc628857474@nixpkgs.nixlore.dev>
In-Reply-To: <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev> <121373.patch.b1fdeba5408f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#discussion_r628857474
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/golden-cheetah/default.nix b/pkgs/applications/misc/golden-cheetah/default.nix
> @@ -73,6 +69,6 @@ in mkDerivation rec {
>      description = "Performance software for cyclists, runners and triathletes";
>      platforms = platforms.linux;
>      maintainers = [ ];
> -    license = licenses.gpl3;
> +    license = licenses.gpl2Only;

```suggestion
    license = licenses.gpl2Plus;
```

See e.g. https://github.com/GoldenCheetah/GoldenCheetah/blob/cabe078453cbe8e136b8adf8d4187a5be878671b/src/Core/main.cpp#L4-L7.
