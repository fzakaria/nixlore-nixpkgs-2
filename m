From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: move makeWrapper to nativeBuildInputs
Date: Wed, 04 Aug 2021 18:04:58 +0000
Message-ID: <132685.c892862179@nixpkgs.nixlore.dev>
In-Reply-To: <132685@nixpkgs.nixlore.dev>
References: <132685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132685#issuecomment-892862179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waait, something felt off.

```
nix-repl> lib.length (lib.mapAttrsToList lib.nameValuePair nixosTests)
434
```

That's not even counting `recurseIntoAttrs` ones.
