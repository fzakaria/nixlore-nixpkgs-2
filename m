From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-bindata: use maintained copy
Date: Sat, 06 Feb 2021 16:30:49 +0000
Message-ID: <112164.c774503199@nixpkgs.nixlore.dev>
In-Reply-To: <112164@nixpkgs.nixlore.dev>
References: <112164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112164#issuecomment-774503199
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running a nixpkgs-review right now:

```
18 packages updated:
browsh docker-machine-kvm2 documize-community go-bindata (2015-10-23 → 3.22.0) go2nix influxdb istioctl kops kops kops magnetico minikube minishift morph ngrok openshift-origin traefik waypoint

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/user/.cache/nixpkgs-review/pr-112164/build.nix
[8/11/21 built, 95 copied (2456.1/2456.4 MiB), 428.5 MiB DL] building ostree-2020.
```
