From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: nondeterministic across different values of NIX_BUILD_CORES
Date: Mon, 26 Jul 2021 00:35:18 +0000
Message-ID: <130309.c886287719@nixpkgs.nixlore.dev>
In-Reply-To: <130309@nixpkgs.nixlore.dev>
References: <130309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130309#issuecomment-886287719
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pull [#57936](https://github.com/NixOS/nixpkgs/pull/57936) changed buildRustCrate from using a fixed number of `codegen-units` to a variable number.

@lagoda-antithesis I suggest that the first thing to do is that you comment on that PR, so that the people that wrote it are made aware of this issue.

(Github links this issue in there automatically, but in contrast to a proper post, it does not send a notification to the people subscribed there.)
