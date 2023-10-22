From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.coreutils-musl: change pname to not break `nix-env`
Date: Sun, 22 Oct 2023 16:48:01 +0000
Message-ID: <259934.c1774141568@nixpkgs.nixlore.dev>
In-Reply-To: <259934@nixpkgs.nixlore.dev>
References: <259934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259934#issuecomment-1774141568
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't personally worry to much about nix-env and pname's. It is fundamentally completely broken by design and using python3 is since years absolutely broken.

```
nix-repl> python38.pname
"python3"

nix-repl> python39.pname
"python3"

nix-repl> python310.pname
"python3"
```
