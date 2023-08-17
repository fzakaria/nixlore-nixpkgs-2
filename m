From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscf: 2.2.0 -> 2.3.0
Date: Thu, 17 Aug 2023 10:51:36 +0000
Message-ID: <249541.c1682065031@nixpkgs.nixlore.dev>
In-Reply-To: <249541@nixpkgs.nixlore.dev>
References: <249541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249541#issuecomment-1682065031
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately there a different test that fail on `x86_64-darwin` now.

Hm that is actually not PySCF failing but the LibXC test suite. One of them is a timeout, the other one not specified (maybe numerics?). The logs are not conclusive. The timeout is likely fixed by https://github.com/NixOS/nixpkgs/pull/249709 but the other failure most likely not. However, I haven't touched LibXC at all and would assume that this problem existed previously.
