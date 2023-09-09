From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ell: 0.57 -> 0.58
Date: Sat, 09 Sep 2023 17:33:42 +0000
Message-ID: <253143.rc1320614953@nixpkgs.nixlore.dev>
In-Reply-To: <253143.patch.0b72a1e93de6@nixpkgs.nixlore.dev>
References: <253143@nixpkgs.nixlore.dev> <253143.patch.0b72a1e93de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253143#discussion_r1320614953
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ell/default.nix b/pkgs/os-specific/linux/ell/default.nix
> @@ -3,18 +3,20 @@
> [...]
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
>      rev = version;
> -    sha256 = "sha256-9d9WMCByQ1TKWpzWe5msts1LG+BKKqwCgaMBbD74/+4=";
> +    sha256 = "sha256-CwUwwvyT541aIvypVMqRhHkVJLna121Cme+v7c0FLWo=";

```suggestion
    hash = "sha256-CwUwwvyT541aIvypVMqRhHkVJLna121Cme+v7c0FLWo=";
```
