From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: enable build on aarch64-darwin (aka Apple Silicon)
Date: Tue, 24 Aug 2021 14:39:09 +0000
Message-ID: <135345.c904701828@nixpkgs.nixlore.dev>
In-Reply-To: <135345@nixpkgs.nixlore.dev>
References: <135345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135345#issuecomment-904701828
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to get it to work!

See the patch in https://dpaste.com/AQQEZTU4D

Note: echo can be removed, although it would be nice to know when signing executes in the log
Note2: llvm bump is not necessary, although GHC complains that 9 is too old.
