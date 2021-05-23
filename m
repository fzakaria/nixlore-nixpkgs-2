From: "uhthomas" <uhthomas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: calico
Date: Sun, 23 May 2021 21:44:15 +0000
Message-ID: <124071.c846628710@nixpkgs.nixlore.dev>
In-Reply-To: <124071@nixpkgs.nixlore.dev>
References: <124071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124071#issuecomment-846628710
X-GitHub-Login: uhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's an option for the NixOS Kubernetes service, [services.kubernetes.kubelet.cni.packages](https://search.nixos.org/options?channel=20.09&show=services.kubernetes.kubelet.cni.packages&from=0&size=50&sort=relevance&query=kubernetes) which I presume would be the place to install CNIs such as Flannel, Calico, etc. There is no package for Calico and so this cannot be used. I'm fine with installing Calico "manually" but it seems a bit weird given there's also [services.kubernetes.kubelet.cni.config](https://search.nixos.org/options?channel=20.09&show=services.kubernetes.kubelet.cni.config&from=0&size=50&sort=relevance&query=kubernetes) and that Flannel doesn't work this way.

Let me know what your thoughts are.
