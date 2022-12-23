From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RetroArch UI missing icons / looks ugly
Date: Fri, 23 Dec 2022 11:39:14 +0000
Message-ID: <206696.c1363879950@nixpkgs.nixlore.dev>
In-Reply-To: <206696@nixpkgs.nixlore.dev>
References: <206696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206696#issuecomment-1363879950
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstreamed a few changes: https://github.com/libretro/RetroArch/pull/14756

I still don't know how to properly hardcode the core info files, so for now we will still need out-of-tree patches. But with this PR above we can practically drop the assets patch (except for the part where we change it to always load from the defaults, but this is trivial).
