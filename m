From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Sun, 20 Feb 2022 01:47:48 +0000
Message-ID: <160051.c1046140718@nixpkgs.nixlore.dev>
In-Reply-To: <160051@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046140718
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, that seems to have worked, @trofi! Here is the patch I applied, the error during `configure` goes away (haven't waited for the full build yet): https://gist.github.com/gordiasdot/d78b4af4e70566376c4a1b0af8969540

I must say, I'm not sure how or why this issue is caused by linker optimization -- for my own curiosity I'd be interesting in understanding this behavior. Thanks!

EDIT: full build succeeded on `x86_64-darwin` 🎉 :
```
/nix/store/nd1n3jmqk0gxjnxg0qpjzfxzbzjnk85q-guile-3.0.8/bin/guile --version
guile (GNU Guile) 3.0.8
Copyright (C) 2021 Free Software Foundation, Inc.

License LGPLv3+: GNU LGPL 3 or later <http://gnu.org/licenses/lgpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
```
