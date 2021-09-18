From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 16:13:48 +0000
Message-ID: <138334.c922334236@nixpkgs.nixlore.dev>
In-Reply-To: <138334@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#issuecomment-922334236
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> setup hooks are sourced, so as long as the order is alright (and you could add it early in the darwin stdenv), it should work just fine.

Yes, you would also need to implement fallbacks for each isMachO call on non-darwin system. Of course, with some hacks that should be possible, but I don't yet see the elegant solution here.
