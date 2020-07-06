From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubebox: init at 0.8.0
Date: Mon, 06 Jul 2020 01:21:43 +0000
Message-ID: <92243.c653969644@nixpkgs.nixlore.dev>
In-Reply-To: <92243@nixpkgs.nixlore.dev>
References: <92243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92243#issuecomment-653969644
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ludovicc Thanks for your review, I suspect the results you obtained obey to unintended side effects of `(cd pkgs/development/node-packages && ./generate.sh)` - which is the textbook instruction of the node docs.

I was wondering anyhow if generating such huge amount of side effects is a good thing, and this might and in a deadlock, since I've no idea how to tackle this.

Looks like @Mic92 's judgment and opinion could help resolve this.
