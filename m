From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM needs additional maintainers (mainly for updates)
Date: Sat, 30 Apr 2022 17:46:31 +0000
Message-ID: <171047.c1114026746@nixpkgs.nixlore.dev>
In-Reply-To: <171047@nixpkgs.nixlore.dev>
References: <171047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171047#issuecomment-1114026746
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should try making the experience of bumping `llvmPackages_git` better as a first step and try to keep it up to date.

Yes, +1. Unfortunately, I'm not sure if that's really possible though. For me the main annoyance was the addition of the GNU install dirs patches. Those regularly cause conflicts and then I have to copy them over to Git, resolve the conflicts, copy the results back, etc. At least for me that required most of the time in the past and is currently keeping me from giving it another go (`llvmPackages_git` is already so outdated that there are likely a lot of conflicts - the required changes for the last major bump can be seen here: https://github.com/NixOS/nixpkgs/pull/154465/files).

> It would be lovely if we could delete older LLVM version

That's also an additional task that I missed. We have quite a lot of old versions... :o

> I'm happy to be a more official LLVM maintainer

IMO it still makes perfect sense to add you and @Ericson2314 to the maintainer list (you don't even have to put in more work - you're already maintaining LLVM and it would simply reflect the current state of things).
As I've written before (https://github.com/NixOS/nixpkgs/pull/154465#issuecomment-1010330966):
> AFAIK you're currently doing by far most of the work anyway and usually end up reviewing other PRs as well.

Feel free to submit a PR at any time ;)

Btw @lovek323 @7c6f434c @dtzWill: What's your current status? IIRC I haven't seen your handles on LLVM PRs/issues often anymore but I could be wrong. Are you still interested in maintaining LLVM?

> Also: Maybe we want to make a “formal” llvm team.

+1, SGTM.
