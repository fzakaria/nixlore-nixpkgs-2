From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droopy: use python 3.7 for macpath
Date: Sun, 30 Aug 2020 16:01:30 +0000
Message-ID: <96671.c683437913@nixpkgs.nixlore.dev>
In-Reply-To: <96671@nixpkgs.nixlore.dev>
References: <96671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96671#issuecomment-683437913
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried using the suggested method of replacing `macpath` with `os.path`? That seems like a better solution to me. Are you still using Mac OS X 9 or lower? It seems like the `macpath` module is mainly focused on support for that.

I'm not sure what the stance of nixpkgs / the nixpkgs maintainers is, but I'd like to see python 2.7 usage reduced to a minimum if possible.

I'd wager it wouldn't be a big path to move to `os.path` usage, but I'm not sure about that.
