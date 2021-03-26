From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Fri, 26 Mar 2021 13:08:16 +0000
Message-ID: <117675.rc602274916@nixpkgs.nixlore.dev>
In-Reply-To: <117675.patch.5dc036c2fd76@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.patch.5dc036c2fd76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602274916
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:

might be best to override kubernetes in the callPackage call so that one can pass the full kubernetes if he wants.
