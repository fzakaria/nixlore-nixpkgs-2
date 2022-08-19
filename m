From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.6 -> 1.12.7
Date: Fri, 19 Aug 2022 02:41:09 +0000
Message-ID: <187257.r1078208787@nixpkgs.nixlore.dev>
In-Reply-To: <187257@nixpkgs.nixlore.dev>
References: <187257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187257#pullrequestreview-1078208787
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

build and test complete :+1: 

```
[nix-shell:~/.cache/nixpkgs-review/pr-187257]$  glooctl check
----------
glooctl binary version (1.12.7) differs from server components (v1.11.6) by at least a minor version.
Consider running:
glooctl upgrade --release=v1.11.6
----------

Checking deployments... OK
Checking pods... OK
Checking upstreams... OK
Checking upstream groups... OK
Checking auth configs... OK
Checking rate limit configs... OK
Checking VirtualHostOptions... OK
Checking RouteOptions... OK
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
