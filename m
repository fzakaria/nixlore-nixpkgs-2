From: "hennersz" <hennersz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: only build kubectl and kubeadm
Date: Sat, 27 Mar 2021 08:56:14 +0000
Message-ID: <117675.rc602692637@nixpkgs.nixlore.dev>
In-Reply-To: <117675.rc602274916@nixpkgs.nixlore.dev>
References: <117675@nixpkgs.nixlore.dev> <117675.rc602274916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117675#discussion_r602692637
X-GitHub-Login: hennersz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl/default.nix b/pkgs/applications/networking/cluster/kubectl/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, kubernetes, installShellFiles }:

doesn't affect the closure size so I'm gonna close the PR
