From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.blis: add missing dependency numpy
Date: Sun, 30 Aug 2020 11:38:35 +0000
Message-ID: <96664.c683409976@nixpkgs.nixlore.dev>
In-Reply-To: <96664@nixpkgs.nixlore.dev>
References: <96664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96664#issuecomment-683409976
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Result of `nixpkgs-review pr 96664` [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built:
- python27Packages.blis

- python37Packages.blis

- python37Packages.spacy

- python37Packages.textacy

- python37Packages.thinc

- python38Packages.blis

- python38Packages.spacy

- python38Packages.textacy

- python38Packages.thinc

`blis` indeed failed when importing an actual function (e..g. `from blis.py import einsum`).
