From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Sat, 26 Aug 2023 14:27:25 +0000
Message-ID: <250396.c1694355287@nixpkgs.nixlore.dev>
In-Reply-To: <250396@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#issuecomment-1694355287
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you should be able to use something like this in place of the `./package.json` on line 52:

This doesn't seem to change anything and lemmy still builds without the commit hash... so I guess your `substituteInPlace` was more correct.
