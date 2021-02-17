From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s doesn't work with unified cgroups and the docker runtime
Date: Wed, 17 Feb 2021 15:41:34 +0000
Message-ID: <111835.c780646018@nixpkgs.nixlore.dev>
In-Reply-To: <111835@nixpkgs.nixlore.dev>
References: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835#issuecomment-780646018
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please let me know, if this is related:
I'm trying to follow the wiki article on kubernetes on nixos: https://nixos.wiki/wiki/Kubernetes
With the configs shown there I run into an error when starting `kubelet.service`

```
failed to run Kubelet: misconfiguration: kubelet cgroup driver: "cgroupfs" is different from docker cgroup driver: "systemd"
```
The full error is very long, I've uploaded it here: https://gist.github.com/pinpox/4058c540a42d47f456c2e87d5ac3f856
