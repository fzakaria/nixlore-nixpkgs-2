From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 04:56:33 +0000
Message-ID: <103183.c729407513@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-729407513
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since opening this PR `pkgsMusl.gdb` has bitrotted so `pkgsMusl.haskellPackages.hello` no longer compiles (why does it depend on gdb anyway...)

I bet the problem is that python has a bad dependency on gdb, such that build-time python (e.g. used in Sphinx) wants a cross gdb.
