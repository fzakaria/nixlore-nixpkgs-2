From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert msize related commits
Date: Tue, 23 Nov 2021 20:33:07 +0000
Message-ID: <147180.c977147693@nixpkgs.nixlore.dev>
In-Reply-To: <147180@nixpkgs.nixlore.dev>
References: <147180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147180#issuecomment-977147693
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even with these msize commits reverted it gets "stuck"  on 
`time nix build ".#nixosTests.installer.simple"`
```
vm-test-run-installer-simple> machine # copying channel...
```
might be this bug https://github.com/NixOS/nix/issues/5304
