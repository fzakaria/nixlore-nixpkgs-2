From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BROKEN PACKAGE: Bottles doesn't start at all after the last update
Date: Thu, 20 Apr 2023 12:15:43 +0000
Message-ID: <226766.c1516226147@nixpkgs.nixlore.dev>
In-Reply-To: <226766@nixpkgs.nixlore.dev>
References: <226766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226766#issuecomment-1516226147
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream problem [bottlesdevs/Bottles#2788](https://github.com/bottlesdevs/Bottles/issues/2788), it was fixed by [bottlesdevs/Bottles#2809](https://github.com/bottlesdevs/Bottles/pull/2809). I'll see if it's better to backport now or to wait for the next version. (Someone already backported it, [ElXreno@36d1edc](https://github.com/ElXreno/nixpkgs/commit/36d1edc50e000761e71ec06d4688038901227a16))

I'm on the `unstable` channel. Just `sudo nixos-rebuild switch --upgrade` should pull in the fixes, right?
Once the pull request has been merged?
