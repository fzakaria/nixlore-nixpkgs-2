From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use sudo when whoami != root
Date: Thu, 23 Feb 2023 19:31:32 +0000
Message-ID: <216710.c1442318521@nixpkgs.nixlore.dev>
In-Reply-To: <216710@nixpkgs.nixlore.dev>
References: <216710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216710#issuecomment-1442318521
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> an alias that does `git push --set-upstream origin/$GIT_CURRENT_BRANCH`,

That'd be equivalent to my `pohu`

```
$ git help pohu
'pohu' is aliased to 'push origin HEAD -u'
```

I've made a habit out of renaming `origin` to `upstream` for everything I don't own.
