From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: init at 0.1.0
Date: Fri, 27 May 2022 19:51:15 +0000
Message-ID: <173782.c1139982089@nixpkgs.nixlore.dev>
In-Reply-To: <173782@nixpkgs.nixlore.dev>
References: <173782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173782#issuecomment-1139982089
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand `gobject-introspection` in `propagatedBuildInputs` is polluting the closure, but I don't know how to solve this. I propose to merge this as is, then someones else with more knowledge, like @jtojnar, can fix it.

This derivation is needed by many gtk programs and the sooner we merge it, the sooner we can update the other programs.
