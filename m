From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apt went "missing"
Date: Tue, 16 Feb 2021 09:53:57 +0000
Message-ID: <110346.c779720284@nixpkgs.nixlore.dev>
In-Reply-To: <110346@nixpkgs.nixlore.dev>
References: <110346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110346#issuecomment-779720284
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a little. #113180 fixes the build, but the binary that can be produced is far from functional. `strace` reveals that apt expects several other files relative to its install location to exist.

As the package is currently defunct and unreachable, I think it is best to remove it.
