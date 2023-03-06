From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix build failure on Darwin
Date: Mon, 06 Mar 2023 12:39:37 +0000
Message-ID: <219794.c1456061210@nixpkgs.nixlore.dev>
In-Reply-To: <219794@nixpkgs.nixlore.dev>
References: <219794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219794#issuecomment-1456061210
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219794` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- wine64Packages.minimal

  6 packages built:

- wine64 (wine64Packages.full ,wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
