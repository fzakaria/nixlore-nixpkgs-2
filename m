From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: Mimic upstream install script
Date: Thu, 19 Nov 2020 09:09:38 +0000
Message-ID: <104190.c730234044@nixpkgs.nixlore.dev>
In-Reply-To: <104190@nixpkgs.nixlore.dev>
References: <104190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104190#issuecomment-730234044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104190` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- lumo

  1 package built:

- clojure

lumo
```
/bin/sh: ./gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted
```
Probably my sandbox broken.
