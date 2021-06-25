From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are we supposed to use clang-unwrapped multi-output?
Date: Fri, 25 Jun 2021 08:00:21 +0000
Message-ID: <128016.c868303095@nixpkgs.nixlore.dev>
In-Reply-To: <128016@nixpkgs.nixlore.dev>
References: <128016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128016#issuecomment-868303095
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the solution is passing ``-isystem${pkgs.llvmPackages_9.clang-unwrapped.lib}/lib/clang/9.0.1/include`` around; though it is not super nice, it seems like the clang wrapper is doing a lot of this sort of thing.
