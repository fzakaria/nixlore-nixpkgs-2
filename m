From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rage: 0.5.1 -> 0.6.0
Date: Mon, 03 May 2021 10:09:08 +0000
Message-ID: <121460.r650229495@nixpkgs.nixlore.dev>
In-Reply-To: <121460@nixpkgs.nixlore.dev>
References: <121460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121460#pullrequestreview-650229495
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121460#issuecomment-831156937)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121460]$ ./results/rage/bin/rage
Usage:
  ./results/rage/bin/rage [--encrypt] -r RECIPIENT [-i IDENTITY] [-a] [-o OUTPUT] [INPUT]
  ./results/rage/bin/rage --decrypt [-i IDENTITY] [-o OUTPUT] [INPUT]

Positional arguments:
  input                       Path to a file to read from.                                                                                                                                                                                
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
