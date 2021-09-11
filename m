From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erofs-utils: 1.2.1 -> 1.3
Date: Sat, 11 Sep 2021 14:26:56 +0000
Message-ID: <137172.rc706619554@nixpkgs.nixlore.dev>
In-Reply-To: <137172.patch.3b25308d3c87@nixpkgs.nixlore.dev>
References: <137172@nixpkgs.nixlore.dev> <137172.patch.3b25308d3c87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137172#discussion_r706619554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/erofs-utils/default.nix b/pkgs/os-specific/linux/erofs-utils/default.nix
> @@ -2,23 +2,23 @@
> [...]
>    pname = "erofs-utils";
> -  version = "1.2.1";
> +  version = "1.3";
>    outputs = [ "out" "man" ];
>  
>    src = fetchgit {
>      url =
>        "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git";

```suggestion
    url = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git";
```
