From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Mon, 13 Dec 2021 07:56:45 +0000
Message-ID: <141398.c992198752@nixpkgs.nixlore.dev>
In-Reply-To: <141398@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#issuecomment-992198752
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teh. I get the following error when trying to build tests: 
```
tzfile.c: In function '__tzfile_read':
tzfile.c:155:36: error: 'ENOENT' undeclared (first use in this function)
         if (__stat64 (new, &st) != ENOENT) {
                                    ^~~~~~
tzfile.c:155:36: note: each undeclared identifier is reported only once for each function it appears in
```
