From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: Add darwin support
Date: Sun, 01 Oct 2023 20:39:53 +0000
Message-ID: <258445.c1742195174@nixpkgs.nixlore.dev>
In-Reply-To: <258445@nixpkgs.nixlore.dev>
References: <258445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258445#issuecomment-1742195174
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't test this but the code looks good. Out of curiosity, do you have an interesting use case?

I work on [decompme](https://github.com/decompme/decomp.me) from a macos machine, with the MSVC toolchain. This requires the djgpp toolchain for x86 (dis)assembly. I'm creating a nix devenv with all the tools preinstalled for easy development.
