From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvm2: fix static compilation; mesa: disable withValgrind if valgrind-light is marked as broken
Date: Sat, 23 Apr 2022 21:10:43 +0000
Message-ID: <169343.c1107650051@nixpkgs.nixlore.dev>
In-Reply-To: <169343@nixpkgs.nixlore.dev>
References: <169343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169343#issuecomment-1107650051
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, let me just move this patch to apply only on 2.03

That's what I suggested before (https://github.com/NixOS/nixpkgs/pull/123743#discussion_r856601236), so it's definitely fine by me. Having the two versions is really not ideal and I personally don't use pkgStatic or pkgsMusl really, but I can see why people want to have it.
