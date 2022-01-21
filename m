From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Fri, 21 Jan 2022 10:38:27 +0000
Message-ID: <155390.c1018386972@nixpkgs.nixlore.dev>
In-Reply-To: <155390@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#issuecomment-1018386972
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind doing:
```
common=$(git merge-base python-unstable staging)
git rebase --onto=$common HEAD^
git push ... ... --force
```

The package can be tested by doing `git merge origin/python-unstable --no-merge --no-ff`
