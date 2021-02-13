From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flashbench: 2012-06-06 -> 2020-01-23
Date: Sat, 13 Feb 2021 07:45:00 +0000
Message-ID: <112897.c778578393@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897#issuecomment-778578393
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, it is always part of the name:
```
nix-repl> builtins.parseDrvName "flashbench-unstable-2020-01-23"
{ name = "flashbench-unstable"; version = "2020-01-23"; }
```

It may make intuitive sense to put the "unstable" in the version field but I think this is misleading since it doesn't match the package name and version that Nix sees.
