From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Tue, 05 Mar 2024 20:27:11 +0000
Message-ID: <234651.c1979581702@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1979581702
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's different from `lib.extend`, as `finalAttrs: args: { ... }` _determines_ the arguments to be passed to `mkDerivationBase`, and that `args` won't be passed into `mkDerivationBase` without going through `finalAttrs: args: { ... }`

Ah! I understand now

I was working on something similar to this PR before I found it.
if anyone's interested it's this branch: <https://github.com/Gerg-L/nixpkgs/tree/mkPain> (it makes builders act just like mkDerivation itself)
