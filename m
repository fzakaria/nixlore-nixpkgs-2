From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 4.4.7 -> 4.4.8
Date: Thu, 26 Aug 2021 10:23:22 +0000
Message-ID: <135762.rc696498004@nixpkgs.nixlore.dev>
In-Reply-To: <135762.patch.a6adf3beab12@nixpkgs.nixlore.dev>
References: <135762@nixpkgs.nixlore.dev> <135762.patch.a6adf3beab12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135762#discussion_r696498004
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kube3d/default.nix b/pkgs/applications/networking/cluster/kube3d/default.nix
> @@ -17,10 +17,9 @@ buildGoModule rec {
>  
>    excludedPackages = "\\(tools\\|docgen\\)";
>  
> -  ldflags = let t = "github.com/rancher/k3d/v4/version"; in
> -    [
> -      "-s" "-w" "-X ${t}.Version=v${version}" "-X ${t}.K3sVersion=v${k3sVersion}"
> -    ];

That's a reformat right?
