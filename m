From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapGAppsHook: use makeBinaryWrapper
Date: Sat, 19 Mar 2022 07:49:41 +0000
Message-ID: <164163.c1072963053@nixpkgs.nixlore.dev>
In-Reply-To: <164163@nixpkgs.nixlore.dev>
References: <164163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164163#issuecomment-1072963053
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey,

As it seems to me, this PR only adds support for `--chdir` for `makeWrapper` and replaces all occurrences of `--run cd`? This seems like a good scope as a start, and I wonder if anyone had any further plans? (why is it a draft?).

I think that perhaps adding a `wrapBinaryGAppsHook`, and to migrate packages to it one by one, could be a good idea since this transition is so intimidating.
