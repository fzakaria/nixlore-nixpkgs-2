From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.44 -> 0.45; iwd: 1.17 -> 1.19
Date: Mon, 08 Nov 2021 15:17:04 +0000
Message-ID: <145070.rc744823554@nixpkgs.nixlore.dev>
In-Reply-To: <145070.patch.76f89efce2b0@nixpkgs.nixlore.dev>
References: <145070@nixpkgs.nixlore.dev> <145070.patch.76f89efce2b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145070#discussion_r744823554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ell/default.nix b/pkgs/os-specific/linux/ell/default.nix
> @@ -7,14 +7,14 @@
> [...]
>    pname = "ell";
> -  version = "0.44";
> +  version = "0.45";
>  
>    outputs = [ "out" "dev" ];
>  
>    src = fetchgit {
>      url = "https://git.kernel.org/pub/scm/libs/${pname}/${pname}.git";

```suggestion
    url = "https://git.kernel.org/pub/scm/libs/ell/ell.git";
```
