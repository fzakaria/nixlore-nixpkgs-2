From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stats: init at 2.9.11
Date: Mon, 21 Aug 2023 09:33:37 +0000
Message-ID: <242057.rc1299864524@nixpkgs.nixlore.dev>
In-Reply-To: <242057@nixpkgs.nixlore.dev>
References: <242057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242057#discussion_r1299864524
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6023,6 +6023,8 @@ with pkgs;
>  
>    starboard = callPackage ../applications/networking/cluster/starboard { };
>  
> +  stats = callPackage ../tools/system/stats { };

```suggestion
  stats = callPackage ../os-specific/darwin/stats { };
```
It may be more appropriate under "os-specific/darwin/stats".
