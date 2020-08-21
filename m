From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] go, buildGoModule, buildGoPackage: default to go 1.15
Date: Fri, 21 Aug 2020 09:49:30 +0000
Message-ID: <95885.c678149688@nixpkgs.nixlore.dev>
In-Reply-To: <95885@nixpkgs.nixlore.dev>
References: <95885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95885#issuecomment-678149688
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages I've checked on `x86-{darwin,linux}`:
- things I maintain (fzf, shfmt, gitAndTools.gh)
- `teams.podman` (podman, buildah, skopeo, cri-o,etc)
- docker, kubernetes, etcd, minikube
- packages using `runVend` (also rechecked hashes just to be sure)
-  packages using`deleteVendor`


Only encountered one problem, a failing test: https://github.com/NixOS/nixpkgs/commit/d559c776a1308662651fd032a1ad10b01736168a
