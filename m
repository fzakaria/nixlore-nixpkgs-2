From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Thu, 01 Jun 2023 21:49:16 +0000
Message-ID: <235454.rc1213718027@nixpkgs.nixlore.dev>
In-Reply-To: <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1213718027
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40747,4 +40747,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  vera = callPackage ../development/tools/analysis { };

```suggestion
  vera = callPackage ../development/tools/analysis/vera { };
```
