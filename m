From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-17_x: 17.0.1 -> 17.1.0
Date: Fri, 26 Nov 2021 02:43:05 +0000
Message-ID: <145865.c979646967@nixpkgs.nixlore.dev>
In-Reply-To: <145865@nixpkgs.nixlore.dev>
References: <145865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145865#issuecomment-979646967
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this broke on aarch64-darwin (I didn't check anything else).

* https://hydra.nixos.org/build/158127677 broken 17.1.0
* https://hydra.nixos.org/build/157479788 previously working 17.0.1

Seems like there's an upstream issue:

* https://github.com/nodejs/node/issues/40783

Note that this was a visible failure in the builds (glad to see those now):

* https://github.com/NixOS/nixpkgs/runs/4202441678
