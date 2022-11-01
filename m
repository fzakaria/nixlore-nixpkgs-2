From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: add aarch64-darwin to platforms list
Date: Tue, 01 Nov 2022 15:06:37 +0000
Message-ID: <198827.c1298653516@nixpkgs.nixlore.dev>
In-Reply-To: <198827@nixpkgs.nixlore.dev>
References: <198827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198827#issuecomment-1298653516
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on the "platforms lists what something is built for" side of the fence. Adding `aarch64-darwin` to most of the darwin packages in Nixpkgs is going to make it harder to figure out whether a package builds natively for aarch64-darwin. And AFAIU it's not actually difficult to use `x86_64-darwin` packages on newer systems, I assume you can add the x86 platform in your configuration somehow, like how Linux x86_64 systems can run i686 packages too?

Re building Purescript from source, I believe the problem is upstream sticks with very old GHC releases for longer than the Haskell maintainers are willing to put up with. So it's not actually an option without major porting effort, if that would even be accepted upstream regularly.
