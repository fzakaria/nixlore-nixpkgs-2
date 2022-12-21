From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usql: 0.13.3 -> 0.13.4
Date: Wed, 21 Dec 2022 21:53:25 +0000
Message-ID: <207143.r1226792835@nixpkgs.nixlore.dev>
In-Reply-To: <207143@nixpkgs.nixlore.dev>
References: <207143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207143#pullrequestreview-1226792835
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me!
```
[nix-shell:~/.cache/nixpkgs-review/pr-207143]$ usql sqlite://test
Connected with driver sqlite3 (SQLite3 3.39.4)
Type "help" for help.

sq:test=> CREATE TABLE nya (prim INT PRIMARY KEY);
CREATE TABLE
sq:test=> SELECT * FROM nya;
(0 rows)

sq:test=> INSERT INTO nya (prim) VALUES (42);
INSERT 1
sq:test=> SELECT * FROM nya;
 prim 
------
   42 
(1 row)

sq:test=> SELECT COS(PI());
 COS(PI()) 
-----------
        -1 
(1 row)
```

Reviewed-by: clerie <clerie@users.noreply.github.com>
