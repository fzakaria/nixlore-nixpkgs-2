From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: set ZPOOL=y
Date: Wed, 14 Jun 2023 15:15:27 +0000
Message-ID: <237734.c1591448491@nixpkgs.nixlore.dev>
In-Reply-To: <237734@nixpkgs.nixlore.dev>
References: <237734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237734#issuecomment-1591448491
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The normal cross mechanism:

```ShellSession
nix-build -A linux_5_15.configfile --argstr crossSystem microblazeel-linux
```
