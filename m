From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 8.3 -> 8.5
Date: Mon, 03 Apr 2023 11:41:04 +0000
Message-ID: <224239.c1494166822@nixpkgs.nixlore.dev>
In-Reply-To: <224239@nixpkgs.nixlore.dev>
References: <224239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224239#issuecomment-1494166822
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this on my slowish x86_64 server:

```

4 packages failed to build:
lutris lutris-free lutris-unwrapped lutris-unwrapped.dist

18 packages built:
grapejuice grapejuice.dist pipelight winbox wine-staging wine64Packages.staging wine64Packages.stagingFull wine64Packages.unstable wine64Packages.unstableFull winePackages.staging winePackages.unstable winePackages.unstableFull wineWowPackages.staging wineWowPackages.stagingFull wineWowPackages.unstable wineWowPackages.unstableFull yabridge yabridgectl
```

where the failures seem to be only timeouts.

```
> subprocess.TimeoutExpired: Command '['/nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/bin/python3.10', 'share/lutris/bin/lutris-wrapper', 'title', '0', '1', 'bash', 'bash', '-c', 'echo Hello World; exec 1>&-; while sleep infinity; do true; done']' timed out after 30 seconds
```
