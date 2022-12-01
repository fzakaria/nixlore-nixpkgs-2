From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Thu, 01 Dec 2022 17:22:00 +0000
Message-ID: <203499.c1334104078@nixpkgs.nixlore.dev>
In-Reply-To: <203499@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#issuecomment-1334104078
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on top of #203963 because the `.dylib` workaround interferes with the incremental build on macOS.  Specifically, the `package.conf` surgery entailed by the `.dylib` workaround causes downstream modules to be rebuilt due to `Cabal`'s change detection
