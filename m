From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: goss
Date: Mon, 10 May 2021 15:41:18 +0000
Message-ID: <121496.c836856302@nixpkgs.nixlore.dev>
In-Reply-To: <121496@nixpkgs.nixlore.dev>
References: <121496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121496#issuecomment-836856302
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @abathur's request I am bringing up the question here from #121929: should we split `dgoss` into a separate package ?
I assumed that since they are different binaries, they would need different packages. Both `goss` and `dgoss` are built and released together in the same github repository. `dgoss` depends on `goss`, but `goss` may be used without it.
