From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: revert a pair of upstream commits on i686
Date: Sat, 17 Dec 2022 18:51:55 +0000
Message-ID: <206582.c1356384304@nixpkgs.nixlore.dev>
In-Reply-To: <206582@nixpkgs.nixlore.dev>
References: <206582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206582#issuecomment-1356384304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to reproduce this error, but am not sure what target to build to do so. Have tried building `pkgsi686Linux.tests.testers.nixosTest-example` (without this fix) which works for me, but I guess this is an i686 _guest_ on my x86_64 _host_?
