From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: All pods crashing with latest version
Date: Tue, 19 Jul 2022 13:16:55 +0000
Message-ID: <181790.c1189041602@nixpkgs.nixlore.dev>
In-Reply-To: <181790@nixpkgs.nixlore.dev>
References: <181790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181790#issuecomment-1189041602
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @collinarnett Can you test from master now?

```console
$ k get deployments -n kube-system
NAME                     READY   UP-TO-DATE   AVAILABLE   AGE
local-path-provisioner   1/1     1            1           2m8s
coredns                  1/1     1            1           2m8s
metrics-server           1/1     1            1           2m7s
traefik                  1/1     1            1           105s
```

Thank you all for your help :smile:  At some point I hope I can help with these issues since I think Kubernetes on nixos is the way to go. I might also get a discussion about a matrix channel started on discourse since there seems to be small cluster of kube-nix people lurking around.

If there is no more discussion to be had on this issue feel free to close it.
