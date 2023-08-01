From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeshark: 41.3 -> 41.6
Date: Tue, 01 Aug 2023 09:26:00 +0000
Message-ID: <246523.r1556547866@nixpkgs.nixlore.dev>
In-Reply-To: <246523@nixpkgs.nixlore.dev>
References: <246523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246523#pullrequestreview-1556547866
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
➜  bin ./kubeshark version
41.6
➜  bin ./kubeshark tap    
2023-08-01T11:23:01+02:00 INF tapRunner.go:50 > Using Docker: registry=docker.io/kubeshark/ tag=latest
2023-08-01T11:23:01+02:00 WRN tapRunner.go:61 > Storage limit cannot be modified while persistentstorage is set to false!
2023-08-01T11:23:01+02:00 INF tapRunner.go:66 > Kubeshark will store the traffic up to a limit (per node). Oldest TCP/UDP streams will be removed once the limit is reached. limit=200Mi
2023-08-01T11:23:01+02:00 INF versionCheck.go:23 > Checking for a newer version...
2023-08-01T11:23:01+02:00 INF common.go:69 > Using kubeconfig: path=/home/kiko/.kube/config
2023-08-01T11:23:01+02:00 INF tapRunner.go:80 > Targeting pods in: namespaces=[""]
...
```
Waiting for ofborg, but changes and binary LGTM

Reviewed-by: qjoly <qjoly@users.noreply.github.com>
