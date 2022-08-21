From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sun, 21 Aug 2022 23:49:47 +0000
Message-ID: <93327.c1221646703@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1221646703
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Say I have a collection of nix-installed software that works for my project, now, and I want to be able to reproduce that in future _or tell someone else how to_. How do I do that? That ‘tell someone else’ could be me writing in a publication ‘download this published data from `<URL>`, then (install NixPkgs and) install tools A, B and C using `nix-shell my-magic-software-set.nix`, and you will see what I'm seeing and can reproduce my research’. I want those instructions to be good for at least ten years.

What about statically compiling the program and storing the executable?  I imagine that could be cheaper in both effort and storage space than directly solving this ticket's posited problem *and* needing to keep all the (transitive!) dependencies around *somewhere* (at least all the source code, which counts as dependencies in Nix).  I think (or am I wrong?) that currently the NixOS Foundation is bearing all the costs of storing built nixpkgs packages indefinitely, but I don't suppose that can continue for ever.
