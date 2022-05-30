From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.structlog: remove unused depedency, little cleanup
Date: Mon, 30 May 2022 06:24:39 +0000
Message-ID: <175389.r988835299@nixpkgs.nixlore.dev>
In-Reply-To: <175389@nixpkgs.nixlore.dev>
References: <175389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175389#pullrequestreview-988835299
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/175389

4 packages failed to build:
python310Packages.graphite_api python310Packages.influxgraph python39Packages.graphite_api python39Packages.influxgraph

8 packages built:
haskellPackages.nvfetcher nvchecker nvfetcher python310Packages.elastic-apm python310Packages.nvchecker python310Packages.structlog python39Packages.elastic-apm python39Packages.structlog
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
