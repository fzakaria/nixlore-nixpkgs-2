From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.compiler.ghcjs has broken
Date: Tue, 03 Jan 2023 00:53:48 +0000
Message-ID: <208812.c1369299119@nixpkgs.nixlore.dev>
In-Reply-To: <208812@nixpkgs.nixlore.dev>
References: <208812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208812#issuecomment-1369299119
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that it might be related to `/nix/store/1gdmj35whkam4bp7s1ck1f06sp020f9z-base-CTime-64-bit-with-ghcjs.patch` in the logs, but I can't seem to find where that patch is coming from or what its contents are

This is not the case. The patch is https://github.com/ghcjs/ghcjs/commit/b7711fbca7c3f43a61f1dba526e6f2a2656ef44c which I tried applying since it changed the offending line, but it doesn't change the result of the compilation, i.e. the error is the same with and without this patch.
