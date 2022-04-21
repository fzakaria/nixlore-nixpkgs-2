From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helm: 3.8.1 -> 3.8.2
Date: Thu, 21 Apr 2022 15:19:27 +0000
Message-ID: <168515.rc855305741@nixpkgs.nixlore.dev>
In-Reply-To: <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
References: <168515@nixpkgs.nixlore.dev> <168515.patch.d8051a6a4c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168515#discussion_r855305741
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/default.nix b/pkgs/applications/networking/cluster/helm/default.nix
> @@ -34,6 +38,6 @@ buildGoModule rec {
>      homepage = "https://github.com/kubernetes/helm";
>      description = "A package manager for kubernetes";
>      license = licenses.asl20;
> -    maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman Chili-Man ];
> +    maintainers = with maintainers; [ rlupton20 edude03 saschagrunert Frostman Chili-Man techknowlogick ];
>    };

```suggestion
    mainProgram = "helm";
  };
```
