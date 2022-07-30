From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.liblarch: fails test at master
Date: Sat, 30 Jul 2022 23:40:49 +0000
Message-ID: <183609.c1200313566@nixpkgs.nixlore.dev>
In-Reply-To: <183609@nixpkgs.nixlore.dev>
References: <183609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183609#issuecomment-1200313566
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Surely since PR #181620 merged in [29316ab](https://github.com/NixOS/nixpkgs/commit/29316ab92b50fab08382da77b91253e9023c6d11).

Not sure what have broke, but adding buildInputs with gtk3 seems to fix it.

https://github.com/NixOS/nixpkgs/pull/184046
