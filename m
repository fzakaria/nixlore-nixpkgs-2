From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.lists.{findFirstIndex,commonPrefix}`: init
Date: Mon, 17 Jul 2023 09:04:40 +0000
Message-ID: <243520.c1637647962@nixpkgs.nixlore.dev>
In-Reply-To: <243520@nixpkgs.nixlore.dev>
References: <243520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243520#issuecomment-1637647962
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `findFirstWithIndex`

This seems like a useful function to factor out.
To simplify it a bit, you could return just the index. That way you don't have to allocate the `{ index, value }` attrset just to ignore `value`. You could call it `findFirstIndex` then.
