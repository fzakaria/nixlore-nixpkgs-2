From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] trafficserver: init at 9.0.0
Date: Sun, 21 Mar 2021 04:08:03 +0000
Message-ID: <114116.rc598217366@nixpkgs.nixlore.dev>
In-Reply-To: <114116.patch.8024536fdcbd@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev> <114116.patch.8024536fdcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116#discussion_r598217366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25463,6 +25463,8 @@ in
>  
>    tdrop = callPackage ../applications/misc/tdrop { };
>  
> +  trafficserver = callPackage ../servers/trafficserver {};

```suggestion
  trafficserver = callPackage ../servers/trafficserver { };
```
