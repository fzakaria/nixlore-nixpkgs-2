From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Mon, 20 Dec 2021 17:31:40 +0000
Message-ID: <146084.c998132533@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-998132533
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should at least fix the test to pass the commit of bumping QEMU

It is not the job of the test to be aware of what commit it is on, as far as I understand it. That's your job as the bisector to fix, then mark as `git bisect good` or `git bisect bad`, the test just cannot be automated between the commit ranges you're using with this problem in the middle, but as the human you simply fix the commit yourself and mark it.
