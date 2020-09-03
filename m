From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable is blocked because of failing luks-format1 test
Date: Thu, 03 Sep 2020 09:56:16 +0000
Message-ID: <96479.c686383574@nixpkgs.nixlore.dev>
In-Reply-To: <96479@nixpkgs.nixlore.dev>
References: <96479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96479#issuecomment-686383574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a bit ridiculous because we end up with this even stupider chain in the runtime closure of lvm2:
> 
> lvm2 → systemd → cryptsetup → different lvm2 → different systemd

Wow, amazing. Do other Linux distros don't care? because they don't distinct between a package's inputs and the package itself? For sure Guix hasn't encountered this issue since they don't even use systemd! See [this](https://lists.gnu.org/archive/html/guix-devel/2018-04/msg00001.html) and [this](https://lists.gnu.org/archive/html/guix-devel/2018-04/msg00050.html).
