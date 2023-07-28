From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.xcode: add automated download helper
Date: Fri, 28 Jul 2023 04:54:00 +0000
Message-ID: <245826.c1655002828@nixpkgs.nixlore.dev>
In-Reply-To: <245826@nixpkgs.nixlore.dev>
References: <245826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245826#issuecomment-1655002828
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m in alignment with @emilazy. One thing I think would be interesting is if it is possible to use `xcodebuild` with the nixpkgs toolchain.

My biggest fear with making it too easy to use Xcode in derivations is people will default to that instead of using the toolchain provided by nixpkgs and working through some of the challenges.

Edit: Though the fact that derivations requiring Xcode cannot be built by Hydra may help to allay that fear.
