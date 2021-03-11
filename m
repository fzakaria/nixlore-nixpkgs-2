From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitleaks: 7.2.2 -> 7.3.0
Date: Thu, 11 Mar 2021 13:31:23 +0000
Message-ID: <115844.r609760852@nixpkgs.nixlore.dev>
In-Reply-To: <115844@nixpkgs.nixlore.dev>
References: <115844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115844#pullrequestreview-609760852
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115844#issuecomment-796735068)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115844]$ ./results/gitleaks/bin/gitleaks --version
7.3.0
...ew/pr-115844]$ ./results/gitleaks/bin/gitleaks -p /home/nix-pkg/nixpkgs/
INFO[0000] opening /home/nix-pkg/nixpkgs/                   
^CWARN[0029] halting gitleaks scan
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
