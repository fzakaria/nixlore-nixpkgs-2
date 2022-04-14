From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: set LimitNOFILE to 65535
Date: Thu, 14 Apr 2022 03:03:23 +0000
Message-ID: <167866.r941741205@nixpkgs.nixlore.dev>
In-Reply-To: <167866@nixpkgs.nixlore.dev>
References: <167866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167866#pullrequestreview-941741205
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After applying this patch, errors like this no longer appear.
```
level=error msg="Failed to get pending EDUs for \"foo.net\"" error="sqlutil.WithTransaction.Begin: dial unix /run/postgresql/.s.PGSQL.5432: socket: too many open files"
level=error msg="Failed to get pending PDUs for \"foo.net\"" error="sqlutil.WithTransaction.Begin: dial unix /run/postgresql/.s.PGSQL.5432: socket: too many open files"
```

Reviewed-by: jian-lin <jian-lin@users.noreply.github.com>
