From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.16 -> 6.17
Date: Sun, 12 Sep 2021 16:55:27 +0000
Message-ID: <137511.c917671814@nixpkgs.nixlore.dev>
In-Reply-To: <137511@nixpkgs.nixlore.dev>
References: <137511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137511#issuecomment-917671814
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, it worked for me on the first try:

```
$ NIXPKGS_ALLOW_UNFREE=1 nixpkgs-review rev wine-6.17
[...]
14 packages updated:
grapejuice lutris lutris lutris-original pipelight winePackages.unstable (6.16 → 6.17) wineUnstable (6.16 → 6.17) wineStaging (6.16-staging → 6.17-staging) winePackages.staging (6.16-staging → 6.17-staging) wine-staging (6.16-staging → 6.17-staging) wineWowPackages.unstable (6.16 → 6.17) wineWowPackages.staging (6.16-staging → 6.17-staging) yabridge yabridgectl
[...]
12 packages built:
grapejuice lutris lutris-free lutris-unwrapped pipelight wineStaging winePackages.staging wineUnstable wineWowPackages.staging wineWowPackages.unstable yabridge yabridgectl
```
