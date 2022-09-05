From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: fix initrd in menu entries for probed systems
Date: Mon, 05 Sep 2022 12:43:53 +0000
Message-ID: <189657.c1236965333@nixpkgs.nixlore.dev>
In-Reply-To: <189657@nixpkgs.nixlore.dev>
References: <189657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189657#issuecomment-1236965333
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would be good to add a comment saying to remove this patch once a new release is cut, but otherwise LGTM.
> 
> Not needed, because with an new release this patch will not apply anymore (it will fail), and we will know that it should be removed.

This still needs more overhead from whatever person are trying to bump, because the person will need to check the reason why the patch failed to apply. If there is a simple comment, it is much easier to reason about it.
