From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.sqlmap: 1.5.8 -> 1.5.9
Date: Fri, 03 Sep 2021 10:34:12 +0000
Message-ID: <136557.r745964417@nixpkgs.nixlore.dev>
In-Reply-To: <136557@nixpkgs.nixlore.dev>
References: <136557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136557#pullrequestreview-745964417
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see hhttps://github.com/NixOS/nixpkgs/pull/136557#issuecomment-912436527)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-136557]$ ./results/python38Packages.sqlmap/bin/sqlmap 
        ___
       __H__
 ___ ___["]_____ ___ ___  {1.5.9#pip}
|_ -| . [.]     | .'| . |
|___|_  [)]_|_|_|__,|  _|
      |_|V...       |_|   http://sqlmap.org

Usage: python3.8 sqlmap [options]

sqlmap: error: missing a mandatory option (-d,...
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
