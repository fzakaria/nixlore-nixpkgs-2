From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 114: ncurses-6.3: 1 advisory [7.1]
Date: Thu, 12 May 2022 18:25:16 +0000
Message-ID: <172513.c1125296990@nixpkgs.nixlore.dev>
In-Reply-To: <172513@nixpkgs.nixlore.dev>
References: <172513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172513#issuecomment-1125296990
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix announce: https://lists.gnu.org/archive/html/bug-ncurses/2022-04/msg00016.html . ncurses snapshot from 20220416 should contain the fix: https://github.com/mirror/ncurses/blob/master/NEWS

```
20220416
	+ add a limit-check to guard against corrupt terminfo data
	  (report/testcase by NCNIPC of China).
...
```

Created an update to latest snapshot as https://github.com/NixOS/nixpkgs/pull/172734 against `staging` (still draft to test against reverse dependencies locally).
