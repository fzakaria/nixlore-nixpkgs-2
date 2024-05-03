From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glorytun: init at 0.3.4
Date: Fri, 03 May 2024 07:19:06 +0000
Message-ID: <153356.rc1588827085@nixpkgs.nixlore.dev>
In-Reply-To: <153356.patch.99a048102041@nixpkgs.nixlore.dev>
References: <153356@nixpkgs.nixlore.dev> <153356.patch.99a048102041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153356#discussion_r1588827085
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5892,6 +5892,8 @@ with pkgs;
>  
>    glogg = libsForQt5.callPackage ../tools/text/glogg { };
>  
> +  glorytun = callPackage ../tools/networking/glorytun { };

```suggestion
```
this should be in `pkgs/by-name` nowadays
