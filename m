From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.systemd breaks post-boot network because of loading driver without firmware
Date: Mon, 22 Aug 2022 00:51:43 +0000
Message-ID: <186963.c1221665296@nixpkgs.nixlore.dev>
In-Reply-To: <186963@nixpkgs.nixlore.dev>
References: <186963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186963#issuecomment-1221665296
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, I'm really just trying to help! I really trust your judgement on what should be done!

I don't have the big picture of all the pieces involved.

So, should we go in the direction of
- making sure nothing in the activation script is loading module
- or making module loading work in the activation script?

I don't have an opinion on that
