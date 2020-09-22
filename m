From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Tue, 22 Sep 2020 11:45:18 +0000
Message-ID: <98381.c696669019@nixpkgs.nixlore.dev>
In-Reply-To: <98381@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#issuecomment-696669019
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [AUR package](https://aur.archlinux.org/packages/fritzing/) adds a [patch](https://aur.archlinux.org/cgit/aur.git/tree/0002-allow-user-and-administrator-to-install-parts-librar.patch?h=fritzing) to allow using a different fritzing-parts repository than the one that they ship.
> I don't know how often the parts library will get updated and how fast that update would land in nixpkgs, but seeing how it has been broken for a while I think it might take its time. The patch would somewhat help with that (but it would also conflict with your current solution of hardcoding the SHA).

That could be an improvement, indeed. But then, the latest fritzing-parts commit is from 19 Sep 2019. Almost seems like a wasted feature, being able to check and update the parts if there are no updates for months...
