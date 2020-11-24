From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Tue, 24 Nov 2020 22:11:04 +0000
Message-ID: <104810.c733262249@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-733262249
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not building yet:
```
cycle detected in the references of '/nix/store/2hd7a5hlazsh3p166s6qra9ls3x72y2b-kglobalaccel-5.76.0' from '/nix/store/p2cxq2vjbjmjz2vmgz9r5lz63vgkjjwa-kglobalaccel-5.76.0-bin'
error: build of '/nix/store/z492yvhrmbdz677iflvwqg6bz4gi4d5c-kglobalaccel-5.76.0.drv' on 'ssh://thrall@192.168.1.2' failed: cycle detected in the references of '/nix/store/2hd7a5hlazsh3p166s6qra9ls3x72y2b-kglobalaccel-5.76.0' from '/nix/store/p2cxq2vjbjmjz2vmgz9r5lz63vgkjjwa-kglobalaccel-5.76.0-bin'
```

Note: kde-frameworks update is required for plasma 5.20. Can split the two commits into separate PRs if the plasma update ends up holding things up, but at the moment its the other way round.
