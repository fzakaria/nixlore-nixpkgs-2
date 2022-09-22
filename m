From: "ararslan" <ararslan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18: init at 1.8.1
Date: Thu, 22 Sep 2022 15:08:08 +0000
Message-ID: <191926.c1255165318@nixpkgs.nixlore.dev>
In-Reply-To: <191926@nixpkgs.nixlore.dev>
References: <191926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191926#issuecomment-1255165318
X-GitHub-Login: ararslan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the cycles to provide an opinion on what we allow Julia to vendor and not for the packaging here?

I unfortunately don't know at this point what absolutely needs to be vendored due to critical patches and what can safely use a system library. Historically the former has been at least LLVM and OpenBLAS and I suspect that's still the case. @staticfloat, as a whisperer of third party dependencies, can you comment on this at all?

I don't really know the NixOS ethos around such things but is it possible to repackage the official binaries from https://julialang.org/download? That should provide the best user experience from a Julia perspective, though perhaps not from a Nix perspective.
