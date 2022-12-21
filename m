From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.13.3 -> 0.13.4
Date: Wed, 21 Dec 2022 19:59:21 +0000
Message-ID: <207143.c1362024276@nixpkgs.nixlore.dev>
In-Reply-To: <207143@nixpkgs.nixlore.dev>
References: <207143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207143#issuecomment-1362024276
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ ./result/bin/usql sqlite://test
Connected with driver sqlite3 (SQLite3 3.39.4)
Type "help" for help.

sq:test=> select cos(pi());
 cos(pi()) 
-----------
        -1 
(1 row)
```
