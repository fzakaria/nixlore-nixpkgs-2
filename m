From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.20
Date: Tue, 28 Feb 2023 07:15:56 +0000
Message-ID: <208706.c1447694381@nixpkgs.nixlore.dev>
In-Reply-To: <208706@nixpkgs.nixlore.dev>
References: <208706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208706#issuecomment-1447694381
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not much breakage, I'll merge this PR to staging now and do a follow up PR on master to pin these:

```
boulder
browserpass
cloudflared
dnsproxy
ent-go
enumer
erigon
eris-go
gomplate
gost
grafana-agent
grafana-loki
gsctl
hyperledger-fabric
ipfs-cluster
kube-router
kubo
ligolo-ng
mgmt
mimir
miniflux
o
ooniprobe-cli
open-policy-agent
pcp
prometheus
protonmail-bridge
syncthing
tinygo
toxiproxy
unifiedpush-common-proxies
unparam
victoriametrics
```

Couple of these just seem to be flaky so I've left them unpinned for now, will check failures on staging-next.

PR: https://github.com/NixOS/nixpkgs/pull/218904
