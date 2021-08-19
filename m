From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.inspect.patterns.isGnu: init
Date: Thu, 19 Aug 2021 17:32:22 +0000
Message-ID: <134798.c902107789@nixpkgs.nixlore.dev>
In-Reply-To: <134798@nixpkgs.nixlore.dev>
References: <134798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134798#issuecomment-902107789
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only thing that gives me pause is, should `isGNU` means something more expansive like GCC + Glibc + Coreutils, etc.? I can just hear the "GNU/linux" partisans weeping, hah.

I suppose we have `isGNU` not `isGCC` already, but maybe it would be better to change that to be `isGCC` and make this `isGlibc`?

Also, as there person that made `is*` in the first place, I didn't expect them to proliferate this much. (I was expecting more the underlying `matchAttrs` with custom "patterns" to be used. The `is*` encourages a sort of boolean blindness more than the `libc == ...` I think, because the latter emphasizes there are potentially many choices / open world. So I would be fine just getting rid of `isMusl` too :).
