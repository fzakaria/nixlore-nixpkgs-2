From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crystal broken on darwin/macOS (not just 0.32.x)
Date: Wed, 28 Jul 2021 12:19:01 +0000
Message-ID: <131268.c888263023@nixpkgs.nixlore.dev>
In-Reply-To: <131268@nixpkgs.nixlore.dev>
References: <131268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131268#issuecomment-888263023
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LoganBarnett please test #131808 by doing 
```bash
gh pr checkout 131808
nix-build '.' -A crystal_1_0
```
both in a cloned nixpkgs

or `nixpkgs-review pr 131808` if that program works on darwin
