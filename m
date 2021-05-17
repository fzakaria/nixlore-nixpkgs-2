From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.2.1 -> 4.3.0
Date: Mon, 17 May 2021 06:42:50 +0000
Message-ID: <123321.r660600086@nixpkgs.nixlore.dev>
In-Reply-To: <123321@nixpkgs.nixlore.dev>
References: <123321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123321#pullrequestreview-660600086
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/123321#issuecomment-842046360)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-123321]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org
[...]
Searching in the Urlscan.io API... 🔍
Searching in the Ctsearch API... 🔍

cache.nixos.org
monitor.nixos.org
planet.nixos.org
status.nixos.org
discourse.nixos.org
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
