From: "tinybeachthor" <tinybeachthor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrangler is broken
Date: Mon, 19 Jun 2023 02:57:20 +0000
Message-ID: <235329.c1596416461@nixpkgs.nixlore.dev>
In-Reply-To: <235329@nixpkgs.nixlore.dev>
References: <235329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235329#issuecomment-1596416461
X-GitHub-Login: tinybeachthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken on `3.1.0`. 

The issue is with `workerd`, included binary which is not fixed for nixos.
```
zsh: no such file or directory: /nix/store/0bd0rqri60r80yq5r5icq5lc191xi55k-wrangler-3.1.0/lib/node_modules/wrangler/node_modules/@cloudflare/workerd-linux-64/bin/workerd
```
