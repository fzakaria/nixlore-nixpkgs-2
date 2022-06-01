From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell-language-server: make linking configureable in wrapper
Date: Wed, 01 Jun 2022 21:23:46 +0000
Message-ID: <158669.c1144152046@nixpkgs.nixlore.dev>
In-Reply-To: <158669@nixpkgs.nixlore.dev>
References: <158669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158669#issuecomment-1144152046
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I‘d be delighted to hear, if anyone is experiencing any TH+hls+linking issues.

@maralorn I spent a while trying to figure out why TH wasn't working in VSCode, and ended up here after seeing TH mentioned in the [HLS troubleshooting guide](https://haskell-language-server.readthedocs.io/en/latest/troubleshooting.html#static-binaries). Many thanks to @sternenseemann for the previous comment explaining how to install with dynamic linking, which seems to have fixed the problem. :tada:
