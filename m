From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Fri, 31 Mar 2023 12:54:02 +0000
Message-ID: <223282.c1491882838@nixpkgs.nixlore.dev>
In-Reply-To: <223282@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#issuecomment-1491882838
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the PR @RaitoBezarius! :)
> 
> IMO we should definitely cc the `llvm` team for completeness here (even though you already seem to be part of it smile): @dtzWill @Ericson2314 @lovek323 @primeos @alyssais @RaitoBezarius @rrbutani @sternenseemann
> 
> Would be great if we could get this into a mergable state ASAP to test `chromiumDev` (M113 will become `chromiumBeta` in a few days and will be released on the 2nd of May so we don't have much time at all, unfortunately (given that we have to test Chromium, fix potential regressions, and backport LLVM 16 to NixOS 22.11, etc.)). IMO it'd be perfectly fine to mark a few "optional" packages as broken for now and fix them via additional PRs (I already used that approach in the past as I only had to add new versions for Chromium).

Let's try to do this :). With @alyssais and @rrbutani we are trying to reduce the differences between llvmPackages_15 and llvmPackages_git.

> 
> > we should stop copying the entire directory and make changes to it, thats not in the nix spirit. probably out of scope for this but something that should eventually be improved.
> 
> Definitely out of scope for this PR! :D
> 
> > I fucked up my previous PR, but I will pull in the next time I try.
> 
> This confuses me. What previous PR? You should be able to just rebase and force push without having to open a new PR.

I created a previous PR which almost mass pinged a lot of people. :)

> PS: I like my old approach of having a dedicated commit to copy the files (e.g., [llvmPackages_13: Copy from llvmPackages_git](https://github.com/NixOS/nixpkgs/pull/132643/commits/f3f86d47220e2c2332d60f6bd0a89b76a628529d) / #132643 / #162104) so that the other commits clearly show the relevant changes but IIRC that hasn't been done since then (and it also has its drawbacks so feel free to use a different approach).

Got it. :)
