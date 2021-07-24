From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apksigner: for apksigcopier, diffoscope, fdroidserver
Date: Sat, 24 Jul 2021 19:26:58 +0000
Message-ID: <131258.rc676035704@nixpkgs.nixlore.dev>
In-Reply-To: <131258.patch.407c9d443775@nixpkgs.nixlore.dev>
References: <131258@nixpkgs.nixlore.dev> <131258.patch.407c9d443775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131258#discussion_r676035704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1105,6 +1105,11 @@ in
>  
>    apksigcopier = callPackage ../development/tools/apksigcopier { };
>  
> +  apksigner = import ../development/tools/apksigner {
> +    inherit runCommand makeWrapper jre;

```suggestion
```
