From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Tue, 09 Nov 2021 15:33:01 +0000
Message-ID: <145071.c964263743@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#issuecomment-964263743
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the situation:
> 
>     * On our Tier 1 platform (`x86_64-linux`), this package fails since 2021-01-03 (so it is broken for at least one stable release)
> 
>     * If we update it, it builds on `x86_64-linux` but starts to fail on `x86_64-darwin` (that pass currently)
> 
>     * Upstream seems abandoned
> 
>     * This library is not dependency of anything on nixpkgs it seems
> 
> 
> Maybe we could just remove it? Seems easier.

Opened a PR removing this package: https://github.com/NixOS/nixpkgs/pull/145209
