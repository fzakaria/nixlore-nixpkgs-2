From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.snowflake-connector-python: 2.3.2 -> 2.3.3
Date: Thu, 15 Oct 2020 21:10:55 +0000
Message-ID: <100624.c709592429@nixpkgs.nixlore.dev>
In-Reply-To: <100624@nixpkgs.nixlore.dev>
References: <100624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100624#issuecomment-709592429
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks to be incompatible with the recent boto bump

```
https://github.com/NixOS/nixpkgs/pull/100624
4 packages failed to build:
python37Packages.snowflake-connector-python python37Packages.snowflake-sqlalchemy python38Packages.snowflake-connector-python python38Packages.snowflake-sqlalchemy
```
