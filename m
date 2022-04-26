From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.labgrid: add packaging module
Date: Tue, 26 Apr 2022 12:55:46 +0000
Message-ID: <170392.r953329314@nixpkgs.nixlore.dev>
In-Reply-To: <170392@nixpkgs.nixlore.dev>
References: <170392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170392#pullrequestreview-953329314
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/170392#issuecomment-1109760994)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-170392]$ ./results/python310Packages.labgrid/bin/labgrid-client 
usage: labgrid-client [-h] [-x URL] [-c CONFIG] [-p PLACE] [-s STATE] [-d] [-v] [-P PROXY] COMMAND ...

options:
  -h, --help            show this help message and exit
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
