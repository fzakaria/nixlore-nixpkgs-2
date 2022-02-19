From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sat, 19 Feb 2022 23:44:32 +0000
Message-ID: <160960.rc810549692@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.c01bca038ae0@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.c01bca038ae0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810549692
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31052,6 +31052,8 @@ with pkgs;
>  
>    mrrescue = callPackage ../games/mrrescue { };
>  
> +  multimc = callPackage ../games/multimc { };

```suggestion
  multimc-bin = callPackage ../games/multimc { };
```

Since this is not being built from source for a reason other than the build from source being too cumbersome or its infrastructure being missing from nixpkgs, this package should clearly hold the `-bin` suffix, just like `firefox-bin` etc.
