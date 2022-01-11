From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Tue, 11 Jan 2022 20:23:19 +0000
Message-ID: <154465.c1010330966@nixpkgs.nixlore.dev>
In-Reply-To: <154465@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#issuecomment-1010330966
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @Ericson2314 and @sternenseemann! :) Unfortunately, `llvmPackages_git` was getting quite outdated.

> Not sure whether we want to merge this now, or wait for more patches to land upstream first, but it was good to at least confirm the CMake is still working

I wouldn't mind merging it. The patches situation isn't ideal (not to say can be a bit frustrating at times :P) but I guess for LLVM it should be fine (and this doesn't make it worse anyway, it just adds a bit more content to Nixpkgs). Hopefully the rest of the big patches will land soon... :)

Anyway: @Ericson2314 and @sternenseemann wouldn't you be interested to add yourself officially as LLVM package maintainers? AFAIK you're currently doing by far most of the work anyway and usually end up reviewing other PRs as well. So it seems like that would really make sense, unless you don't want to for some reason. (AFAIK most listed LLVM maintainers aren't that active btw, e.g., I'm only in there since I ended up having to add new versions for Chromium.)
