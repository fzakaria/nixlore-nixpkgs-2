From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.2.0 -> 4.2.1
Date: Sun, 16 May 2021 08:26:14 +0000
Message-ID: <123192.r660417335@nixpkgs.nixlore.dev>
In-Reply-To: <123192@nixpkgs.nixlore.dev>
References: <123192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123192#pullrequestreview-660417335
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/123192#issuecomment-841785698)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-123192]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org

Searching in the CertSpotter API... 🔍
[...]
Searching in the Ctsearch API... 🔍

channels.nixos.org
cache-fastly.nixos.org
search.nixos.org
svn.nixos.org
ssl.nixos.org
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
