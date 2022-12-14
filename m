From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pex: 2.1.137 -> 2.1.140
Date: Wed, 14 Dec 2022 21:22:15 +0000
Message-ID: <206043.c1352221631@nixpkgs.nixlore.dev>
In-Reply-To: <206043@nixpkgs.nixlore.dev>
References: <206043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206043#issuecomment-1352221631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it copies its own file from the nix store but than files to write to it because its read-only:

```
╭─[~/.cache/nixpkgs-review/pr-206043]
╰─ % /nix/store/46xh7826mlf3rrq8wx9bddfw5zmxg93v-python3.10-pex-2.1.118/bin/pex
[Errno 13] Permission denied: '/tmp/tmpb1dma963/.bootstrap/pex/__init__.py'
```
