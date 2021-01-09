From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: 0.1.94 -> 0.1.95
Date: Sat, 09 Jan 2021 23:37:10 +0000
Message-ID: <108756.c757384272@nixpkgs.nixlore.dev>
In-Reply-To: <108756@nixpkgs.nixlore.dev>
References: <108756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108756#issuecomment-757384272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108756` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- python37Packages.sentencepiece: log was empty
- python38Packages.sentencepiece: log was empty
- python39Packages.sentencepiece: log was empty
- sentencepiece: log was empty

Failing because of gperftools fails to build.
