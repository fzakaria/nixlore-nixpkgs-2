From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Wed, 24 May 2023 03:39:44 +0000
Message-ID: <230498.c1560414303@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1560414303
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, I want to override the params in generic.nix but repl says otherwise. Prolly, I'm missing the point.

```
nix-repl> linuxPackages.zfsUnstable.override.__functionArgs
{ callPackage = false; kernel = true; linuxKernel = false; stdenv = false; }
```
