From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openusd: init at 23.11
Date: Tue, 28 Nov 2023 17:02:57 +0000
Message-ID: <252218.c1830305840@nixpkgs.nixlore.dev>
In-Reply-To: <252218@nixpkgs.nixlore.dev>
References: <252218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252218#issuecomment-1830305840
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes
- rebased on master with working osl version
- removed commented-out materialx flags
- Bump version to 23.11

I tried again to move the plugins, with ` "-DPXR_INSTALL_LOCATION=${placeholder "out"}/share/openusd/plugin/*/"`, and it still doesn't work, although the same kind of path works with something like this, so I'm not sure how else I'd use those: `PXR_PLUGINPATH_NAME=/nix/store/zydyq1flcjsajv1ghw8dp1y01jby8dwc-python3.11-OpenUSD-23.11/share/usd/plugin/*/ ./result/bin/usdview ~/repos/openusd-experiments/simpleShading.usd`
