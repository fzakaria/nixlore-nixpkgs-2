From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-manager: Use literal newline to fix shell syntax
Date: Sat, 02 Jul 2022 06:10:59 +0000
Message-ID: <179796.c1172843373@nixpkgs.nixlore.dev>
In-Reply-To: <179796@nixpkgs.nixlore.dev>
References: <179796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179796#issuecomment-1172843373
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I see what the problem is, I didn't notice that in the other PR: In `''` strings, newlines are escaped with `''\n`, not just `\n`, which inserts the literal characters "\n" instead. So I think this fix here is good.

So how did this fix the original issue, then?
