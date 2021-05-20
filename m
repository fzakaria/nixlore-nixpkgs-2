From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: fix generated kubeconfig
Date: Thu, 20 May 2021 21:16:00 +0000
Message-ID: <123831.c845482666@nixpkgs.nixlore.dev>
In-Reply-To: <123831@nixpkgs.nixlore.dev>
References: <123831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123831#issuecomment-845482666
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually don't yet seem to be the entire, proper fix:
```
machine1 # [  181.117598] kube-proxy[1997]: F0520 21:15:11.570357    1997 server.go:489] invalid configuration: [context was not found for specified context: local, cluster has no server defined]
```
