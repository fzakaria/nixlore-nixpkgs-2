From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xformers: init at 0.0.20
Date: Sun, 28 May 2023 15:25:31 +0000
Message-ID: <234557.c1566173455@nixpkgs.nixlore.dev>
In-Reply-To: <234557@nixpkgs.nixlore.dev>
References: <234557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234557#issuecomment-1566173455
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234557 --extra-nixpkgs-config '{ config = { allowUnfree = true; cudaSupport = true; cudaCapabilities = ["8.9"]; cudaForwardCompat = false; }; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- python310Packages.pyre-extensions
- python310Packages.pyre-extensions.dist
- python310Packages.xformers
- python310Packages.xformers.dist
- python311Packages.pyre-extensions
- python311Packages.pyre-extensions.dist
