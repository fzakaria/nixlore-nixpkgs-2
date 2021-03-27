From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Sat, 27 Mar 2021 12:13:01 +0000
Message-ID: <117447.c808723262@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-808723262
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The resulting binaries in $PWD/out are x86-out though

Might be that koka only targets `x86` and always defaults to `x86_64`, but would have dig to the code a bit more to confirm. <https://github.com/koka-lang/koka/blob/e330ca7c835f9f899134451e5d710420f7572362/src/Compiler/Options.hs#L259>

Maybe it's easiest to open an upstream issue about it and ask for clarification iirc the maintainer is responsive these days.
