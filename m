From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocollage: init at 1.4.5
Date: Wed, 05 Apr 2023 23:01:18 +0000
Message-ID: <210567.rc1159107349@nixpkgs.nixlore.dev>
In-Reply-To: <210567.patch.85136c2586ee@nixpkgs.nixlore.dev>
References: <210567@nixpkgs.nixlore.dev> <210567.patch.85136c2586ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210567#discussion_r1159107349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16140,6 +16140,9 @@ with pkgs;
>  
>    pachyderm = callPackage ../applications/networking/cluster/pachyderm { };
>  
> +  photocollage = callPackage ../applications/graphics/photocollage {
> +    python = python3;
> +  };

```suggestion
  photocollage = callPackage ../applications/graphics/photocollage { };
```
