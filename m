From: "hennersz" <hennersz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 21:43:14 +0000
Message-ID: <117675.rc602600459@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602549632@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602549632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602600459
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23690,9 +23690,7 @@ in
>  
>    kubernix = callPackage ../applications/networking/cluster/kubernix { };
>  
> -  kubeconform = callPackage ../applications/networking/cluster/kubeconform { };

Yes this is a mistake
