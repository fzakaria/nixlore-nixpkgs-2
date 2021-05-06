From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 7.4.1 -> 7.5.0
Date: Thu, 06 May 2021 06:58:14 +0000
Message-ID: <121879.r653025149@nixpkgs.nixlore.dev>
In-Reply-To: <121879@nixpkgs.nixlore.dev>
References: <121879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121879#pullrequestreview-653025149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/121879#issuecomment-833277423)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-121879]$ ./results/gitleaks/bin/gitleaks -h
Usage:
  gitleaks [OPTIONS]

Application Options:
  -v, --verbose             Show verbose output from scan
  -q, --quiet               Sets log level to error and only output leaks, one json object per line
  -r, --repo-url=           Repository URL                                                                                                                                                           
[...]                
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
