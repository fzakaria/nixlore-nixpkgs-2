From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal fails to compile on macos
Date: Sun, 20 Nov 2022 10:01:36 +0000
Message-ID: <164648.c1321086569@nixpkgs.nixlore.dev>
In-Reply-To: <164648@nixpkgs.nixlore.dev>
References: <164648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164648#issuecomment-1321086569
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interestingly, crystal (and kakoune-cr which I needed this for) builds and runs for me successfully on macOS 13.0.1, aarch64-darwin, nixpkgs [872fcee](https://github.com/NixOS/nixpkgs/commit/872fceeed60ae6b7766cc0a4cd5bf5901b9098ec). It does still print these warnings and a lot of "object file was built for newer macOS version (13.0) than being linked (11.0)", though.
> 
> However crystal2nix still fails to build with the same error as the one for crystal above, and I also failed to build the x86_64 version of kakoune-cr (failed in crystal-1.0.0 like above) through pkgsx86_64Darwin. Since it looks like only crystal-1.2 is supported on aarch64 and it builds fine there, I assume that only older versions (or at least only 1.0.0) are broken. Would it be possible to build it the same on x86_64-darwin as for aarch64-darwin that at least the broken flag can be removed for the main package?

Feel free to make a PR.
