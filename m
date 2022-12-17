From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release: build iso_minimal_new_kernel for stable
Date: Sat, 17 Dec 2022 00:29:14 +0000
Message-ID: <204773.c1355872198@nixpkgs.nixlore.dev>
In-Reply-To: <204773@nixpkgs.nixlore.dev>
References: <204773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204773#issuecomment-1355872198
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Missing: discussions in chat rooms about how it was deemed undesirable to remove the `zfs` feature from the `new_kernel` iso. I have a solution I proposed here, but it seems it is either being unseen, ignored or undesirable.
> 
> * [Removes zfs from only the "new_kernel" installer variants #59863 (comment)](https://github.com/NixOS/nixpkgs/pull/59863#issuecomment-932789533)

I would be really in favor of this solution, but I guess it takes some work group focus on it to get it in time.

Meanwhile, we can merge this one before the next release IMHO. I do not know if it's a good idea to backport the new kernel as it can break things on some machines, breaking backward compat.
