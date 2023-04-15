From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/systems: add UEFI systems for i686, aarch64, x86_64 as examples
Date: Sat, 15 Apr 2023 15:43:15 +0000
Message-ID: <226145.c1509874707@nixpkgs.nixlore.dev>
In-Reply-To: <226145@nixpkgs.nixlore.dev>
References: <226145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226145#issuecomment-1509874707
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since we're not sure yet what the best triple to use is going to be (since GNU is unlikely to ever support UEFI in the standard toolchain, we might want to use the LLVM ones here), I don't think it's useful to add the examples until we can actually prove we can build stuff on them. The examples should come at the end of the bringup process.

I transformed this PR into something that will introduce Lanzaboote's stub as an example.
