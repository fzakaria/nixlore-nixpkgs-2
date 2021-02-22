From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screen: apply patch for CVE-2021-26937
Date: Mon, 22 Feb 2021 10:07:04 +0000
Message-ID: <113929.r595186139@nixpkgs.nixlore.dev>
In-Reply-To: <113929@nixpkgs.nixlore.dev>
References: <113929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113929#pullrequestreview-595186139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113929#issuecomment-782932335)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113929-1]$ ./results/screen/bin/screen -h
Use: ./results/screen/bin/screen [-opts] [cmd [args]]
 or: ./results/screen/bin/screen -r [host.tty]

Options:
-4            Resolve hostnames only to IPv4 addresses.
[...]
```

Full disclosure: I'm only an "occasionally `screen` user" when forced to.

Still, looks good to me. UI works, new windows are created, navigation possible, no segfaults

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
