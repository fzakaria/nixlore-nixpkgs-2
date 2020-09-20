From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sun, 20 Sep 2020 08:24:29 +0000
Message-ID: <97407.c695759935@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-695759935
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I reverted f38ed04f0cf62db01eb6a26f4804ecc12c5f4de6 and tried building a proper compiler, but the build fails while compiling `hscolour` with the (now successfully installed) binary distribution of `ghc`. So reverting back to `patchelf-0.11` is no feasible workaround for this issue.
