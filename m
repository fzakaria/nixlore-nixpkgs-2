From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 12:08:15 +0000
Message-ID: <150580.c994729564@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-994729564
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand: I think hope users willing to risk the integrity of their system by combining very fresh kernel versions with ZFS are also capable enough to add an override to their systems disabling the check as they like.

It's a very good point. Options are often meant as a convenience for a common pattern. This isn't going to be something very common or that we should encourage people to do. People who want to do this will know how...

I don't have a strong opinion, but I think @rien makes a good point.
