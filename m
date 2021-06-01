From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Tue, 01 Jun 2021 21:27:35 +0000
Message-ID: <125234.c852457165@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-852457165
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nix-build --arg crossSystem "{ config = \"i686-unknown-netbsd\"; }" -A hello` I still get a configure time error for binutils at e6d4cd3bf3be8a96a2472a7c82ba2181af936acc.

```
*** ld does not support target i686-unknown-netbsd
*** see ld/configure.tgt for supported targets
```
