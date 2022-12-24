From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xk6: init at 0.6.1
Date: Sat, 24 Dec 2022 01:05:50 +0000
Message-ID: <163018.rc1056707045@nixpkgs.nixlore.dev>
In-Reply-To: <163018.rc1038752241@nixpkgs.nixlore.dev>
References: <163018@nixpkgs.nixlore.dev> <163018.rc1038752241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163018#discussion_r1056707045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7078,6 +7078,10 @@ with pkgs;
>  
>    k6 = callPackage ../development/tools/k6 { };
>  
> +  xk6 = callPackage ../development/tools/k6/xk6.nix {
> +      go = go_1_17;

```suggestion
    go = go_1_17;
```
