From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fastapi: 0.79.0 -> 0.79.1
Date: Fri, 26 Aug 2022 18:23:35 +0000
Message-ID: <187524.c1228792310@nixpkgs.nixlore.dev>
In-Reply-To: <187524@nixpkgs.nixlore.dev>
References: <187524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187524#issuecomment-1228792310
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, `ormar` is currently failing on master at 9ce248ee.

Result of `nixpkgs-review pr 187524` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.ormar
- python39Packages.ormar

  17 packages built:

- dyndnsc
- etebase-server (python310Packages.etebase-server)
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.json-logging
- python310Packages.slowapi
- python310Packages.strawberry-graphql
- python39Packages.dependency-injector
- python39Packages.etebase-server
- python39Packages.fastapi
- python39Packages.fastapi-mail
- python39Packages.json-logging
- python39Packages.slowapi
- python39Packages.strawberry-graphql
- soco-cli
- theharvester
