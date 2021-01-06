From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.delta: 0.5.0 -> 0.5.1
Date: Wed, 06 Jan 2021 01:03:58 +0000
Message-ID: <108509.c754997903@nixpkgs.nixlore.dev>
In-Reply-To: <108509@nixpkgs.nixlore.dev>
References: <108509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108509#issuecomment-754997903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108509` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- bat-extras.batdiff: log was empty
- gitAndTools.delta: log https://hastebin.com/raw/ogimozumah <https://hastebin.com/raw/ogimozumah>

We should report this upstream/disable tests for darwin.
