From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: 3.0.3 -> 3.0.4
Date: Mon, 21 Feb 2022 23:32:51 +0000
Message-ID: <160070.r889163201@nixpkgs.nixlore.dev>
In-Reply-To: <160070@nixpkgs.nixlore.dev>
References: <160070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160070#pullrequestreview-889163201
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

`nixpkgs-review pr 160070` was a monster: 
```
[0/48356 built, 2/526/38534 copied (6057.9/349053.0 MiB), 4777.7/135609.0 MiB DL]
```
So I've had to use:
```shell
$ curl -Ls https://github.com/NixOS/nixpkgs/pull/160070.diff | git apply -
$ nix -L build -f . apparmor-bin-utils apparmor-kernel-patches apparmor-pam apparmor-parser apparmor-profiles apparmor-utils
```

Reviewed-by: ju1m <ju1m@users.noreply.github.com>
