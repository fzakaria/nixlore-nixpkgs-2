From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Sun, 04 Dec 2022 10:19:30 +0000
Message-ID: <203932.rc1038944263@nixpkgs.nixlore.dev>
In-Reply-To: <203932.rc1038943837@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev> <203932.rc1038943837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#discussion_r1038944263
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27822,6 +27822,8 @@ with pkgs;
>  
>    calibre-web = callPackage ../servers/calibre-web { };
>  
> +  inherit (callPackage ../applications/networking/cluster/calico {}) calico-apiserver calico-app-policy calico-cni-plugin calico-kube-controllers calico-pod2daemon calico-typha calicoctl confd-calico;

fair, but I am unclear on how to break apart these words, can you make a proposal that is syntactically valid?
