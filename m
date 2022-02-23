From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwgen-secure fails to find its word list
Date: Wed, 23 Feb 2022 17:27:00 +0000
Message-ID: <161552.c1049027090@nixpkgs.nixlore.dev>
In-Reply-To: <161552@nixpkgs.nixlore.dev>
References: <161552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161552#issuecomment-1049027090
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB: There are some new commits we could pull in as well. I'd happily come with a PR myself, but need to learn how to fix this bug first.
```
[2022-02-23 18:25:36] 0 x10an14@home-desktop:~/github/pwgen_secure
-> $ git rev-parse HEAD
e3626cc4e9300f123b2ce8842c0e561a37254569
[2022-02-23 18:26:00] 0 x10an14@home-desktop:~/github/pwgen_secure
-> $ git log --stat v0.9.1..HEAD
commit e3626cc4e9300f123b2ce8842c0e561a37254569 (HEAD -> master, origin/master, origin/HEAD)
Author: Michael Munger <michael@highpoweredhelp.com>
Date:   Thu Jan 27 03:33:38 2022 -0500

    Added output as a single column

 pwgen_secure/rpg.py | 17 ++++++++++++-----
 spwgen.py           |  1 +
 2 files changed, 13 insertions(+), 5 deletions(-)

commit 0bbaa659172c436dd239e81d6de653b4d1499c6d
Author: Michael Munger <michael@highpoweredhelp.com>
Date:   Thu Jan 27 03:24:41 2022 -0500

    Fixed a bug for defining user patterns

 pwgen_secure/rpg.py | 2 ++
 requirements.txt    | 1 +
 spwgen.py           | 8 ++++----
 3 files changed, 7 insertions(+), 4 deletions(-)
[2022-02-23 18:26:10] 0 x10an14@home-desktop:~/github/pwgen_secure
-> $
```
