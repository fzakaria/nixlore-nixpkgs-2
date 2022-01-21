From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fastapi: 0.71.0 -> 0.72.0
Date: Fri, 21 Jan 2022 00:55:54 +0000
Message-ID: <155708.c1018062032@nixpkgs.nixlore.dev>
In-Reply-To: <155708@nixpkgs.nixlore.dev>
References: <155708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155708#issuecomment-1018062032
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that there are some failures.

Result of `nixpkgs-review pr 155708` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.json-logging
- python310Packages.ormar
- python310Packages.slowapi
- python39Packages.ormar

  9 packages built:

- dyndnsc
- python310Packages.dependency-injector
- python310Packages.fastapi
- python39Packages.dependency-injector
- python39Packages.fastapi
- python39Packages.json-logging
- python39Packages.slowapi
- soco-cli
- theharvester
