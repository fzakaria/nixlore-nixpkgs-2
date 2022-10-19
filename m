From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.21 -> 1.12.31
Date: Wed, 19 Oct 2022 17:34:52 +0000
Message-ID: <192772.r1148020776@nixpkgs.nixlore.dev>
In-Reply-To: <192772@nixpkgs.nixlore.dev>
References: <192772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192772#pullrequestreview-1148020776
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and works

```
$ /nix/store/i7zh5x24vsbv471zk7vadkgsa55qianz-nix-2.11.0/bin/nix-shell /home/nelson/.cache/nixpkgs-review/pr-192772/shell.nix --run glooctl check
Checking deployments... OK
Checking pods... OK
Checking upstreams... OK
Checking upstream groups...
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
