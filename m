From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freetype: format
Date: Tue, 10 Aug 2021 21:47:55 +0000
Message-ID: <133165.c896335915@nixpkgs.nixlore.dev>
In-Reply-To: <133165@nixpkgs.nixlore.dev>
References: <133165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133165#issuecomment-896335915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It breaks git blame

``git blame --ignore-rev``. Not my fault that GitHubs UI does not expose those features.

> For example if I wanted to revert the last nss update:

If there was a really urgent pressing issue to revert the nss update then just also revert the formatting commit but I don't think that will happen. Firefox requires the latest version most of the time and that won't change in the future. Reverting an update is always the last option and is normally not done.

> Of course there will be some people like you who think this should be done, and others like me who think it shouldn't be done. But this is why we should discuss it first instead of "just doing" it.

Nothing happened the last months and I don't believe this discussion will move anywhere in the next months. This is just stalling.

---

It is far more work to tell people that the code they copied from some (core) library is outdated and does not follow current coding standard at all.
