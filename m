From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nassl: improve overridden openssl versions
Date: Sun, 07 Nov 2021 00:47:25 +0000
Message-ID: <144939.c962531151@nixpkgs.nixlore.dev>
In-Reply-To: <144939@nixpkgs.nixlore.dev>
References: <144939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144939#issuecomment-962531151
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144939` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python38Packages.nassl
- python38Packages.sslyze
- python39Packages.nassl
- sslyze (python39Packages.sslyze)

Seems like a flaky test maybe?

> Oh of course that's the bug I'm trying to fix.
>
> Could it have been the "trying to build the python 3.8 and 3.9 versions at the same time and colliding on ports" darwin problem?

Also possible.
