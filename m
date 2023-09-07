From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] coreutils: 9.3 -> 9.4
Date: Thu, 07 Sep 2023 11:58:04 +0000
Message-ID: <252165.r1615264443@nixpkgs.nixlore.dev>
In-Reply-To: <252165@nixpkgs.nixlore.dev>
References: <252165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252165#pullrequestreview-1615264443
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails to build on aarch64-linux
```
patching sources
sed: can't read ./tests/tail-2/assert.sh: No such file or directory
/nix/store/wwlxdnf6xpfg5hlrjykry6w7p8pihv7j-bootstrap-stage4-stdenv-linux/setup: line 148: pop_var_context: head of shell_variables not a function context
```
