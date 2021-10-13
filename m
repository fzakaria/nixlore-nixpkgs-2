From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: 4.2.1 -> 4.3.0
Date: Wed, 13 Oct 2021 17:49:56 +0000
Message-ID: <141090.c942568194@nixpkgs.nixlore.dev>
In-Reply-To: <141090@nixpkgs.nixlore.dev>
References: <141090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141090#issuecomment-942568194
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running the example client + server pair together and that seemed to be working fine. I also tried ttyd (never used it, but it looks like fun!), which didn't seem to have any hiccups with the connection (runs in a browser with websockets).

Note @fabaff : I rebased on master and didn't see the driftnet issue. Not sure if the master revision this is based on might be broken?

It cross-compiles (to aarch64-multiplatform) too, which is nice.
