From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cq-editor: update to Spyder 4 and Python 3.8
Date: Mon, 12 Oct 2020 22:29:17 +0000
Message-ID: <100126.c707376917@nixpkgs.nixlore.dev>
In-Reply-To: <100126@nixpkgs.nixlore.dev>
References: <100126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100126#issuecomment-707376917
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `spyder_3` was broken recently, if I am correct.

I see now. `/nix/store/r1pg69f8k3bnh8cf5si23b50brax67n6-python3.8-spyder-3.3.6/bin/spyder3` is indeed broken. I consider this a library and forgot that was even there. `cq-editor` doesn't use the executable. I've got a patch for `spyder_3`'s setup.py that removes it and the xdg desktop app stuff.
