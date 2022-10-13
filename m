From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Thu, 13 Oct 2022 18:37:10 +0000
Message-ID: <195126.c1278026711@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1278026711
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this seems to be an issue of `MIT-SHM`, similar to a Steam issue here: #109466

I have a quick patch to test this out and it now starts with `wine-tkg-staging-fsync-git-7.18`. I want to do further testing to see if there are any other issues i can find before opening a PR.

https://github.com/imsofi/nixpkgs/commit/f694266942b644aadb586240aab690a66672a01a
