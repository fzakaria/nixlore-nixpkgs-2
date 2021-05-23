From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: calico
Date: Sun, 23 May 2021 19:55:52 +0000
Message-ID: <124071.c846615964@nixpkgs.nixlore.dev>
In-Reply-To: <124071@nixpkgs.nixlore.dev>
References: <124071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124071#issuecomment-846615964
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe Flannel was probably packaged for NixOS because it's also used outside of kubernetes

https://github.com/flannel-io/flannel#getting-started-on-docker

I've found some docs about installing Calico outside of kube (https://docs.projectcalico.org/getting-started/bare-metal/) but if your goal is to use it in kube I'm wondering what's wrong with the officially provided methods of deployment?

I'd be interested in packaging it but I just want to understand your motivations :sweat_smile:

Do you want to build your own images using nix and deploy them to the cluster?
Do you want to define calico as a systemd service on your NixOS host?
Do you just want the calicoctl on your NixOS hosts?
