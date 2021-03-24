From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slowhttptest: init at 1.8.2
Date: Wed, 24 Mar 2021 12:05:11 +0000
Message-ID: <117407.rc600415825@nixpkgs.nixlore.dev>
In-Reply-To: <117407.patch.31439b83161b@nixpkgs.nixlore.dev>
References: <117407@nixpkgs.nixlore.dev> <117407.patch.31439b83161b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117407#discussion_r600415825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25285,6 +25285,8 @@ in
>  
>    slop = callPackage ../tools/misc/slop {};
>  
> +  slowhttptest = callPackage ../tools/security/slowhttptest {};

```suggestion
  slowhttptest = callPackage ../tools/security/slowhttptest { };
```
