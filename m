From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 14:40:43 +0000
Message-ID: <189582.c1237143968@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1237143968
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about just skipping the `make selfcheck` on Darwin only? Something like `doCheck = !stdenv.isDarwin`?
> 
> This should eventually get sorted out when we start versioning and releasing libtexpdf separately — which is on our todo list but not an immanent thing.

To me that seems like an okay workaround for now if you also add a comment explaining that, due to install name and makefile shenanigans, tests cannot be run on Darwin for now.
