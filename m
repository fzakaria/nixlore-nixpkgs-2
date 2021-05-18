From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 18 May 2021 14:56:43 +0000
Message-ID: <118232.c843243491@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#issuecomment-843243491
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is quite cleanly written and documented.

Most of the praise goes to Andi's initial critical reviews.

> I am a bit worried about the running time.

It is on the rather slow side, but that can easily be improved in a future pull request. Fetching the zips only once should straight up give a 3x improvement, and then we can still talk about parallelizing downloads (but I think that one thread should cap out on the wandwidth, since it's all on the same server).
