From: "mjsir911" <mjsir911@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php.buildEnv: Provide a `dev` output with utilities pointing to us
Date: Mon, 28 Feb 2022 19:34:07 +0000
Message-ID: <123535.c1054593556@nixpkgs.nixlore.dev>
In-Reply-To: <123535@nixpkgs.nixlore.dev>
References: <123535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123535#issuecomment-1054593556
X-GitHub-Login: mjsir911
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Anything to be done to move this along? I've been using it successfully with 
```
let php=(import (builtins.fetchTarball https://github.com/talyz/nixpkgs/archive/refs/heads/php-dev-output.tar.gz) {}).php80;
```
for a while now but would love to see this in mainline soon
