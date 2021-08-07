From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The pkgs.vector doesn't build on master nor release 21.05
Date: Sat, 07 Aug 2021 12:25:20 +0000
Message-ID: <132976.c894648241@nixpkgs.nixlore.dev>
In-Reply-To: <132976@nixpkgs.nixlore.dev>
References: <132976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132976#issuecomment-894648241
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just verified on both darwin and nixos there is no build problem.
can you check the vector source and see if you can find jemalloc
It should be removed from the commit I have.
Is there anything particular about your setup that could generate this?

could you try building with `-vvv` just to try to get more information

also I just realized that I was getting the build from the binary cache. Is there anything preventing you from getting it from the binary cache for a while ?
I can definitely investigate that building from source on the next vector update.
