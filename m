From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace base64 encoded hashes
Date: Thu, 04 Jun 2020 22:57:12 +0000
Message-ID: <89423.c639159796@nixpkgs.nixlore.dev>
In-Reply-To: <89423@nixpkgs.nixlore.dev>
References: <89423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89423#issuecomment-639159796
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not mistaken, base64 hashes were introduced in 2.0 (https://github.com/NixOS/nix/commit/c0015e87af70f539f24d2aa2bc224a9d8b84276b) and SRI in 2.2 (https://github.com/NixOS/nix/commit/6024dc1d97212130c19d3ff5ce6b1d102837eee6). The problem with this PR is that it's not consistent with what node2nix generates automatically (e.g. in pkgs/development/node-packages/node-packages.nix).
