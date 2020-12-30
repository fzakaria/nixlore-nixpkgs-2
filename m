From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2020.12.1 -> 2020.12.2
Date: Wed, 30 Dec 2020 15:57:42 +0000
Message-ID: <107975.c752671681@nixpkgs.nixlore.dev>
In-Reply-To: <107975@nixpkgs.nixlore.dev>
References: <107975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107975#issuecomment-752671681
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107975` [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python39Packages.denonavr

  6 packages built:

- home-assistant
- python37Packages.HAP-python
- python37Packages.denonavr
- python38Packages.HAP-python
- python38Packages.denonavr
- python39Packages.HAP-python

`denonavr` doesn't build with Python 3.9 but builds with older Pythons. Looks like an upstream issue, should we report it and disable the build of `denonavr` on Python 3.9 :thinking: ?

But approving it anyway since the default Python is 3.8 so it should be ok.
