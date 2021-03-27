From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.managesieve: 0.7 -> 0.7.1
Date: Sat, 27 Mar 2021 13:45:57 +0000
Message-ID: <117709.r622650968@nixpkgs.nixlore.dev>
In-Reply-To: <117709@nixpkgs.nixlore.dev>
References: <117709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117709#pullrequestreview-622650968
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117709#issuecomment-808734568)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117709]$ ./results/sieveshell/bin/sieveshell -h
usage: sieveshell [-h] [--authname AUTHNAME] [--user USERNAME] [--passwd PASSWD] [--realm REALM] [--auth-mech AUTH_MECH] [--script SCRIPT] [--use-tls] [--insecure-transport] [--port PORT] [-v] server

positional arguments:
  server

optional arguments:
  -h, --help            show this help message and exit
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
