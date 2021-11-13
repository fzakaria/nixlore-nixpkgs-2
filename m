From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] python3Packages.distributed: add patch for CVE-2021-42343
Date: Sat, 13 Nov 2021 22:54:32 +0000
Message-ID: <145499.c968159955@nixpkgs.nixlore.dev>
In-Reply-To: <145499@nixpkgs.nixlore.dev>
References: <145499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145499#issuecomment-968159955
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retesting myself. I think it would be awfully strange if this broke `datashader`, because it adds a single line that ensures a worker limits the interfaces it's listening on: https://github.com/dask/distributed/commit/afce4be8e05fb180e50a9d9e38465f1a82295e1b#diff-e83d0afb3644690a014c25fe7d78b4aa4e78c2f283f82efef6baffebaa068e65
