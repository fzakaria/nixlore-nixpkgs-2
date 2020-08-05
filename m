From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spacenav: init package and module
Date: Wed, 05 Aug 2020 18:41:40 +0000
Message-ID: <94234.c669390708@nixpkgs.nixlore.dev>
In-Reply-To: <94234@nixpkgs.nixlore.dev>
References: <94234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94234#issuecomment-669390708
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if there is a better way to suggest changes, but I have a couple of commits on top of yours, at https://github.com/KoviRobi/nixpkgs/commits/spacenav-nixpkgs. I reopened this, as this work is still based you yours, but I can close this and create a new PR if you want.

If you want to fold my changes into yours, you should be able to do (I think)
```
git remote add kovirobi-spacenav https://github.com/KoviRobi/nixpkgs.git
git fetch kovirobi-spacenav
git rebase kovirobi-spacenav/spacenav-nixpkgs
```
failing that, you can just `git cherry-pick` individual commits from mine :)
