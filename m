From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] GPU access in the sandbox
Date: Fri, 10 Nov 2023 05:09:12 +0000
Message-ID: <256230.c1805096799@nixpkgs.nixlore.dev>
In-Reply-To: <256230@nixpkgs.nixlore.dev>
References: <256230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256230#issuecomment-1805096799
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for explaining @SomeoneSerge ! I was under the impression that the only path necessary here was `/run/opengl-driver/lib`, but it sounds like `/dev/nvidia*` plays into this mix as well which I had not previously considered. 

I lean slightly away from "cuda" given that it is such an overloaded term, but happy to go with whichever naming you feel makes the most sense!
