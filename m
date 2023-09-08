From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zig Issue Tracking
Date: Fri, 08 Sep 2023 00:07:41 +0000
Message-ID: <248016.c1710907363@nixpkgs.nixlore.dev>
In-Reply-To: <248016@nixpkgs.nixlore.dev>
References: <248016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248016#issuecomment-1710907363
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the idea is to reuse the current one, it will require at least some form of platform detection, possibly mapping the platform description of Nixpkgs to a set of obscure Zig flags.

Also, I have no idea how that splicing beast works. When I created `waf.hook`, it broke cross compilation, and the fixup was  a ridiculous `wafHook = waf.hook`.
What if the current `zig_0_x.hook` is not spliceable?

Since then I joined the anti-splicing party. But it is a story for another day.
