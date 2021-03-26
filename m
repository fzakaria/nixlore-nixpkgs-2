From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Fri, 26 Mar 2021 23:54:38 +0000
Message-ID: <117731.rc602636027@nixpkgs.nixlore.dev>
In-Reply-To: <117731.patch.443e02269ce3@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev> <117731.patch.443e02269ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#discussion_r602636027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29925,6 +29925,8 @@ in
>      callPackage ../applications/networking/cluster/terraform-providers {}
>    );
>  
> +  terraforming = callPackage ../applications/networking/cluster/terraforming {};

```suggestion
  terraforming = callPackage ../applications/networking/cluster/terraforming { };
```
