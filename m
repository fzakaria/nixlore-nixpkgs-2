From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.14 -> 5.15
Date: Thu, 02 Dec 2021 13:59:52 +0000
Message-ID: <148271.c984653190@nixpkgs.nixlore.dev>
In-Reply-To: <148271@nixpkgs.nixlore.dev>
References: <148271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148271#issuecomment-984653190
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais perhaps I missed something, but do we have a new backporting policy which contradicts `Anything that does not cause user or downstream dependency regressions can be backported`?

Apart from the fact that it doesn't seem breaking, it contains compatibility for Linux 5.15 (which is also on 21.11), so IMHO the `Services which require a client to be up-to-date regardless`-bulletpoint also applies here (in case we see `strace` as "client" to the kernel). Finally, I can't remember `strace` breaking things recently, so it doesn't seem risky to me.

But perhaps I'm missing something, anyway, I'm happy to discuss (and perhaps reconsider) that :)
