From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Fri, 30 Apr 2021 01:43:55 +0000
Message-ID: <121117.rc623530579@nixpkgs.nixlore.dev>
In-Reply-To: <121117.patch.61195ff5c77d@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev> <121117.patch.61195ff5c77d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#discussion_r623530579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19245,6 +19245,8 @@ in
>      boost = boost17x;
>    };
>  
> +  rpiplay = callPackage ../servers/rpiplay {};

```suggestion
  rpiplay = callPackage ../servers/rpiplay { };
```
