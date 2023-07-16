From: "akho" <akho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Sun, 16 Jul 2023 19:41:09 +0000
Message-ID: <243838.c1637173746@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1637173746
X-GitHub-Login: akho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reading and your comments!

> 1. A personal opinion that this would be better as a patch file. The patch can have more surrounding context and in some cases can warn us if upstream changes their code in such a way that requires updating it.

I thought about this a bit and looked at prior art (`rg zoneinfo pkgs/`). It seems that both approaches are present in Nixpkgs, and I found it easier to use `substituteInPlace` once, rather than having a patch with `@tzdata@` or smth and then a `substituteAll` on top.

I may be wrong though.

> 2. How difficult would it be to write a test that can check the output from the repro?

I don’t have experience writing tests in Nixpkgs. Shouldn’t be hard though. Is there a helpful blog post I could read to learn?
