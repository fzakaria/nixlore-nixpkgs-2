From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add wireguard to boot kernel modules
Date: Mon, 06 Nov 2023 22:04:50 +0000
Message-ID: <254259.c1796816809@nixpkgs.nixlore.dev>
In-Reply-To: <254259@nixpkgs.nixlore.dev>
References: <254259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254259#issuecomment-1796816809
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Commit message should start with `nixos/wireguard: ...`, not `nixpkgs/wireguard: ...` :-)
* I'm no authority on wireguard or boot.kernelModules, but based on the commit message, why not make the forced loading of wireguard conditional on security.lockKernelModules?
