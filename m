From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pep257: rename to pydocstyle, python3Packages.pytest-pep257: abandoned by upstream
Date: Tue, 29 Mar 2022 09:28:17 +0000
Message-ID: <162222.c1081641629@nixpkgs.nixlore.dev>
In-Reply-To: <162222@nixpkgs.nixlore.dev>
References: <162222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162222#issuecomment-1081641629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always do the following which seems to work:

Replace X with the number of commits.

```
git fetch --all
git rebase --onto=$(git merge-base upstream/staging upstream/staging-next) HEAD~X
git push -f
```

----


@ofborg eval
