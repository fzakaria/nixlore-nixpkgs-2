From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs fails to build on macOS
Date: Wed, 03 May 2023 09:46:53 +0000
Message-ID: <207527.c1532738275@nixpkgs.nixlore.dev>
In-Reply-To: <207527@nixpkgs.nixlore.dev>
References: <207527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207527#issuecomment-1532738275
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is “just” a flaky test suite (or was). The issue doesn't seem to be present anymore (`haskell.compiler.ghcjs.bootPkgs.http2` currently builds fine on darwin).

There has also been unrelated ghcjs breakage, so I'd encourage you to test 44f30edf5661d86fb3a95841c35127f3d0ea8b0f (or more recent) again.
