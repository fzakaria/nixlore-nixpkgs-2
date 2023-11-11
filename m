From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Sat, 11 Nov 2023 16:35:29 +0000
Message-ID: <257225.c1806860258@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#issuecomment-1806860258
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked and there really is a `.got`

`ejabberd-deps> /nix/store/k1ix2jkvgn9n77rmxjlssgqxm3wgxiqi-erlang-24.3.4.14/lib/erlang/bin/escript rebar get-deps && :> deps/.got`

Let's add a comment above it that says
`'.got' is not a typo`
so no one makes the same mistake 


let's also add `.github` to `rm -rf .git`, remember to update the hash.
