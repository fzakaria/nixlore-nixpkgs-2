From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 19:47:03 +0000
Message-ID: <117675.rc602549632@nixpkgs.nixlore.dev>
In-Reply-To: <117675.patch.5dc036c2fd76@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.patch.5dc036c2fd76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602549632
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23690,9 +23690,7 @@ in
>  
>    kubernix = callPackage ../applications/networking/cluster/kubernix { };
>  
> -  kubeconform = callPackage ../applications/networking/cluster/kubeconform { };

Was that removed by mistake?
