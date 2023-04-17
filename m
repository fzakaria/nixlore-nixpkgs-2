From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbomnix: init at 1.4.5
Date: Mon, 17 Apr 2023 10:09:26 +0000
Message-ID: <224993.rc1168469040@nixpkgs.nixlore.dev>
In-Reply-To: <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
References: <224993@nixpkgs.nixlore.dev> <224993.patch.8fae5ee32130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224993#discussion_r1168469040
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18759,6 +18759,8 @@ with pkgs;
>  
>    sawjap = callPackage ../development/tools/java/sawjap { };
>  
> +  sbomnix = callPackage ../tools/security/sbomnix { };

```suggestion
  sbomnix = python3.pkgs.callPackage ../tools/security/sbomnix { };
```

This seems to be the preferred method for python applications
