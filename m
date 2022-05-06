From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeBinaryWrapper: add -Wno-overlength-strings
Date: Fri, 06 May 2022 13:58:08 +0000
Message-ID: <171819.c1119652551@nixpkgs.nixlore.dev>
In-Reply-To: <171819@nixpkgs.nixlore.dev>
References: <171819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171819#issuecomment-1119652551
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this also work for clang on macOS?

I guess it might be useful to add a test specifically with really long strings.

That way, this problem will be immediately evident if we try to make binary wrappers work for another OS/compiler in the future - or if gcc/clang changes its behavior in the future.
