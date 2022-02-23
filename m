From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Wed, 23 Feb 2022 18:51:09 +0000
Message-ID: <160733.c1049102309@nixpkgs.nixlore.dev>
In-Reply-To: <160733@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#issuecomment-1049102309
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> On 23. Feb 2022, at 17:11, Gabriella Gonzalez ***@***.***> wrote:
> 
> ﻿
> I fixed the nix-diff upper bound for attoparsec
> 
> I'm working on switching the dhall-lsp-server dependency on the deprecated haskell-lsp to the newer lsp package
> 
Awesome! We’ll be updating Stackage/Hackage from time to time, so fixes can be done upstream and we’ll benefit here as well.
> However, I have no idea how to fix the pipes-extras failure. That looks like an unrelated issue with the reflection package
> 
If it’s on darwin only, then yes. I’d appreciate it if someone would be able to debug the bizarre test failure there.

> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android. 
> You are receiving this because you were mentioned.
