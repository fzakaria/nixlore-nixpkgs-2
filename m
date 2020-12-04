From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_featureserv: 1.1.1 -> 1.2.0
Date: Fri, 04 Dec 2020 20:18:04 +0000
Message-ID: <105911.c738997258@nixpkgs.nixlore.dev>
In-Reply-To: <105911@nixpkgs.nixlore.dev>
References: <105911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105911#issuecomment-738997258
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm add the following:
```nix
  buildFlagsArray = [ "-ldflags=-s -w -X github.com/CrunchyData/pg_featureserv/conf.setVersion=${version}" ];
```
Otherwise `pg_featureserv -v` doesn't show version.
