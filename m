From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ghc 9.2 overrides
Date: Thu, 10 Mar 2022 15:30:58 +0000
Message-ID: <163560.c1064187138@nixpkgs.nixlore.dev>
In-Reply-To: <163560@nixpkgs.nixlore.dev>
References: <163560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163560#issuecomment-1064187138
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding the patch file: for reliability, it's better not to create fixed-output derivations that depend on resources that may vanish, such as unmerged PRs and unmerged commits, so I'm keeping the copied file instead of changing to `fetchpatch`.

I think you can work around that by using an explicit url referencing the commit.
You get it by replacing `pull/<id>/commits` with `commit` in the url.
In this case: `https://github.com/protolude/protolude/commit/47820a36c25ea6f0c6e44382f7d4f3507358b8e7`
I think those never go away. (Only exception I know are DMCA takedowns.)
