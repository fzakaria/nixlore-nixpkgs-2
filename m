From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.2.18 -> 1.2.21
Date: Wed, 19 May 2021 19:17:03 +0000
Message-ID: <120995.r663575291@nixpkgs.nixlore.dev>
In-Reply-To: <120995@nixpkgs.nixlore.dev>
References: <120995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120995#pullrequestreview-663575291
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/120995

2 packages marked as broken and skipped:
postgresql11Packages.tds_fdw postgresqlPackages.tds_fdw

1 package failed to build:
pgloader

11 packages built:
check-mssql-health freetds perl530Packages.DBDsybase perl532Packages.DBDsybase php73Extensions.pdo_dblib php74Extensions.pdo_dblib php80Extensions.pdo_dblib rubyPackages.tiny_tds rubyPackages_2_6.tiny_tds rubyPackages_3_0.tiny_tds sqsh
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
