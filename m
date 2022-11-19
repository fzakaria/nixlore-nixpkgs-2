From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 19 Nov 2022 03:16:19 +0000
Message-ID: <199231.rc1027024489@nixpkgs.nixlore.dev>
In-Reply-To: <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.patch.a4bdbb7073ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1027024489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2690,6 +2690,9 @@ with pkgs;
>  
>    gmnitohtml = callPackage ../applications/misc/gmnitohtml { };
>  
> +  go2tv = callPackage ../applications/video/go2tv { };
> +  go2tv-lite = callPackage ../applications/video/go2tv { withGui = false; };

```suggestion
  go2tv-lite = go2tv.override { withGui = false; };
```
