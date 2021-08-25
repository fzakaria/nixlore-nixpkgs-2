From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-qt: add qtsvg depedency
Date: Wed, 25 Aug 2021 16:54:13 +0000
Message-ID: <135683.r738596360@nixpkgs.nixlore.dev>
In-Reply-To: <135683@nixpkgs.nixlore.dev>
References: <135683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135683#pullrequestreview-738596360
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Do the following change at the top of the file + the other suggestion:

```patch
- , msgpack, neovim, python3Packages, qtbase }:
+ , msgpack, neovim, python3Packages, qtbase, qtsvg }:
```
