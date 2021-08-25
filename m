From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.adv_cmds: darwin.adv_cmds
Date: Wed, 25 Aug 2021 22:33:50 +0000
Message-ID: <103172.c905920802@nixpkgs.nixlore.dev>
In-Reply-To: <103172@nixpkgs.nixlore.dev>
References: <103172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103172#issuecomment-905920802
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce with:
```
nix-build channel:nixpkgs-unstable -A darwin.adv_cmds --check
nix-build channel:nixpkgs-unstable -A darwin.adv_cmds --check --no-sandbox
```

@nomeata You still don't have access to a builder? Running under dtruss might help to figure out what arguments are passed to setrlimit.
