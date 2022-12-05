From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "nixos/lib: add /home to pathsNeededForBoot""
Date: Mon, 05 Dec 2022 15:38:02 +0000
Message-ID: <204290.c1337590256@nixpkgs.nixlore.dev>
In-Reply-To: <204290@nixpkgs.nixlore.dev>
References: <204290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204290#issuecomment-1337590256
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed.

I will close this pr since:
- the issue it tries to fix should not affect many people,
- the issue it tries to fix can be workarounded locally by `neededForBoot`,
- and this pr "makes it difficult to put `/home` on something more esoteric" (I did not notice this before).
