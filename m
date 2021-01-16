From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Sat, 16 Jan 2021 09:42:03 +0000
Message-ID: <109482.c761535250@nixpkgs.nixlore.dev>
In-Reply-To: <109482@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#issuecomment-761535250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109482` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.aiocoap

  2 packages failed to build and are new build failures:

- python37Packages.aiocoap: log https://termbin.com/ju9h <https://termbin.com/ju9h>
- python38Packages.aiocoap: log https://termbin.com/xon2 <https://termbin.com/xon2>

3 packages built:

- python37Packages.linkheader
- python38Packages.linkheader
- python39Packages.linkheader

Darwin fails because of sandbox.
