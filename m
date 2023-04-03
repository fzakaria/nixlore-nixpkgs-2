From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 8.3 -> 8.5
Date: Mon, 03 Apr 2023 11:46:05 +0000
Message-ID: <224239.c1494172653@nixpkgs.nixlore.dev>
In-Reply-To: <224239@nixpkgs.nixlore.dev>
References: <224239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224239#issuecomment-1494172653
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get everything to build in my VM, but it kernel panicked right after `nixpkgs-review` finished and was preparing the `nix-shell`. Everything did build at least, but it’s not formatted per `report.md`.

    22 packages built:
    grapejuice grapejuice.dist lutris lutris-free lutris-unwrapped lutris-unwrapped.dist pipelight winbox wine-staging wine64Packages.staging wine64Packages.stagingFull wine64Packages.unstable wine64Packages.unstableFull winePackages.staging winePackages.unstable winePackages.unstableFull wineWowPackages.staging wineWowPackages.stagingFull wineWowPackages.unstable wineWowPackages.unstableFull yabridge yabridgectl
