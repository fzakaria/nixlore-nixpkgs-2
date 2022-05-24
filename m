From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuweb: add -fcommon workaround
Date: Tue, 24 May 2022 06:51:58 +0000
Message-ID: <174020.c1135479618@nixpkgs.nixlore.dev>
In-Reply-To: <174020@nixpkgs.nixlore.dev>
References: <174020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174020#issuecomment-1135479618
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason you can't do all of those `-fcommon workaround`s in one single PR

It's a good question!

I usually look into every package for a possibility to fix it properly instead of adding a `-fno-common` workaround. That takes some time (~months). It's very hard to do in one go (or by one person). Sending one package at a time gets incremental progress towards completion. I'd prefer more people to send these fixes :) (I found it very hard to review or collaborate on giant PRs like `glibc-2.33 -> 2.34` update.)

Sometimes it's not clear where the fix should go: into `staging` or into `master`. Dealing with them on package-by-package basis is more manageable.
