From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Sun, 30 Jan 2022 19:54:36 +0000
Message-ID: <153388.c1025218112@nixpkgs.nixlore.dev>
In-Reply-To: <153388@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#issuecomment-1025218112
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would merge this so the module isn't broken anymore. However, the seafile test is broken for ofborg and on my machine.

It would be nice if the seahub package didn't just dump the source tarball into `$out` but used appropriate directories like `$out/bin` and removed file like `pylintrc` and directories like `tests/` that aren't necessary.
But that can also be fixed in a subsequent PR.
