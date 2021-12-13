From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: refactor tests
Date: Mon, 13 Dec 2021 22:03:10 +0000
Message-ID: <150498.c992950251@nixpkgs.nixlore.dev>
In-Reply-To: <150498@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498#issuecomment-992950251
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why did ofborg try `podman.tests.default`?

That was me calling `ofborg build` manually in another comment I removed.

> The correct attribute is `podman.tests.podman.default` ...

`ofborg` doesn't seem to like moving the tests a level deeper, `ofborg test podman` / `ofborg build podman.tests` are now no op which isn't what I intended. I'll have to poke around the other tests and the `ofborg` code to see if this can be made to work.
