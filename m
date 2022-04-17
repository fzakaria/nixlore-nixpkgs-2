From: "zaphar" <zaphar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs podman and qemu on darwin don't play well together
Date: Sun, 17 Apr 2022 23:32:59 +0000
Message-ID: <169118.c1100968363@nixpkgs.nixlore.dev>
In-Reply-To: <169118@nixpkgs.nixlore.dev>
References: <169118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169118#issuecomment-1100968363
X-GitHub-Login: zaphar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. It would be nice if there was a way for us to tell podman where qemu stuff was so it didn't try to guess from a few hard coded paths but I'm not confident that upstream will be doing so anytime soon. I guess I'll have to get something done via an overlay but that kind of sucks.
