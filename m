From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kuttl: init at version 0.9.0
Date: Wed, 31 Mar 2021 01:39:07 +0000
Message-ID: <118113.rc604536708@nixpkgs.nixlore.dev>
In-Reply-To: <118113.patch.2d3b93f4ee5b@nixpkgs.nixlore.dev>
References: <118113@nixpkgs.nixlore.dev> <118113.patch.2d3b93f4ee5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118113#discussion_r604536708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23702,6 +23702,11 @@ in
>  
>    kubectl = callPackage ../applications/networking/cluster/kubectl { };
>  
> +  kuttl = callPackage ../applications/networking/cluster/kuttl {
> +    # This package does not work with Go 1.16

```suggestion
```
