From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: pin to go 1.17
Date: Wed, 20 Jul 2022 22:27:34 +0000
Message-ID: <182213.rc926102842@nixpkgs.nixlore.dev>
In-Reply-To: <182213.patch.41e371106b9f@nixpkgs.nixlore.dev>
References: <182213@nixpkgs.nixlore.dev> <182213.patch.41e371106b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182213#discussion_r926102842
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16115,7 +16115,10 @@ with pkgs;
>  
>    kubeaudit = callPackage ../tools/security/kubeaudit { };
>  
> -  kubectx = callPackage ../development/tools/kubectx { };
> +  kubectx = callPackage ../development/tools/kubectx {
> +    # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild

```suggestion
```
