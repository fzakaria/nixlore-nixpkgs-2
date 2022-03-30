From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Wed, 30 Mar 2022 20:27:04 +0000
Message-ID: <152163.c1083592047@nixpkgs.nixlore.dev>
In-Reply-To: <152163@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#issuecomment-1083592047
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with the side-by-side packaging. 2.0 won't fully replace 1.x for some time so we should keep it for a bit. [According to upstream](https://dev.yorhel.nl/doc/ncdu2),
>I will continue to maintain the C version of ncdu for as long as there are people who use it.

I think the system-dependent alias is too much magic though. Best to keep `ncdu = ncdu_1` everywhere for least surprise.
