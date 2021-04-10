From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: 1.7.0 -> 1.8.0
Date: Sat, 10 Apr 2021 11:59:24 +0000
Message-ID: <119000.r632915008@nixpkgs.nixlore.dev>
In-Reply-To: <119000@nixpkgs.nixlore.dev>
References: <119000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119000#pullrequestreview-632915008
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/119000#issuecomment-817125396)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-119000]$ ./results/gerbera/bin/gerbera -h
Gerbera UPnP Media Server - https://gerbera.io
Usage:
  gerbera [OPTION...]

  -D, --debug          Enable debugging
  -e, --interface arg  Interface to bind with
  -p, --port arg       Port to bind with, must be >=49152
[...]
```

Change looks good to me. Besides the failing tests.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
