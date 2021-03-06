From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datasets: 1.1.2 -> 1.4.1
Date: Sat, 06 Mar 2021 18:07:37 +0000
Message-ID: <115237.rc588912084@nixpkgs.nixlore.dev>
In-Reply-To: <115237.patch.7ceb2fb023f5@nixpkgs.nixlore.dev>
References: <115237@nixpkgs.nixlore.dev> <115237.patch.7ceb2fb023f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115237#discussion_r588912084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3072,6 +3072,8 @@ in {
>  
>    hug = callPackage ../development/python-modules/hug { };
>  
> +  huggingface_hub = callPackage ../development/python-modules/huggingface_hub { };

```suggestion
  huggingface-hub = callPackage ../development/python-modules/huggingface-hub { };
```
