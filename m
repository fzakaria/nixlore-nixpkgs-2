From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix source exceeding output limit
Date: Mon, 29 Mar 2021 07:33:09 +0000
Message-ID: <117923.r622934739@nixpkgs.nixlore.dev>
In-Reply-To: <117923@nixpkgs.nixlore.dev>
References: <117923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117923#pullrequestreview-622934739
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
hash mismatch in fixed-output derivation '/nix/store/ac35g59cncv16lh79dzgkdqpvkz6y011-qtwebengine-a059e74.tar.gz':
  wanted: sha256:0646fk8gg6lcsp1c50is9jcvr7yifn508709jgds90cnvzzb42mx
  got:    sha256:1bgymdia4r1rknd92anxsr13d3xkcgq4xr89y6syi9v25f4nb7fb
```
Maybe the tar/gz creation isn't deterministic; I don't know.
