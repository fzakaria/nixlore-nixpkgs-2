From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hedgedoc manage_users looks for a git repository, fails to start
Date: Mon, 13 May 2024 03:40:41 +0000
Message-ID: <189213.c2106576089@nixpkgs.nixlore.dev>
In-Reply-To: <189213@nixpkgs.nixlore.dev>
References: <189213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189213#issuecomment-2106576089
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not difficult...
```
> nix shell nixpkgs#hedgedoc nixpkgs#nodejs
> manage_users
node:internal/modules/cjs/loader:1146
  throw err;
  ^

Error: Cannot find module '../lib/logger'
Require stack:
...
```
