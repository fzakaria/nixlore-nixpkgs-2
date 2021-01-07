From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiqvia: init 0.3.1
Date: Thu, 07 Jan 2021 18:07:04 +0000
Message-ID: <108680.c756284217@nixpkgs.nixlore.dev>
In-Reply-To: <108680@nixpkgs.nixlore.dev>
References: <108680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108680#issuecomment-756284217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108680` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.pyiqvia: log https://hastebin.com/raw/ixucozigon <https://hastebin.com/raw/ixucozigon>
- python38Packages.pyiqvia: log https://hastebin.com/raw/himihejiza <https://hastebin.com/raw/himihejiza>
- python39Packages.pyiqvia: log https://hastebin.com/raw/ubegosalib <https://hastebin.com/raw/ubegosalib>

Probably needs a  ``__darwinAllowLocalNetworking = true;``
