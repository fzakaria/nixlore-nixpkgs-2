From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Sat, 05 Mar 2022 15:15:58 +0000
Message-ID: <161773.rc820114881@nixpkgs.nixlore.dev>
In-Reply-To: <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820114881
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lqxVariant = {
> +    inherit version;
> +    suffix = "lqx1";
> +    sha256 = "z/KCE+s2Wg9Wbo+QOYhbCQXyPlWpIyMORBmuZg3h50o=";
> +    isLqx = true;
> +  };
> +in
> +let

```suggestion
```
