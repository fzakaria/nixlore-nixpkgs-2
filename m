From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scc: 2.13.0 -> 3.0.0
Date: Thu, 25 Feb 2021 18:44:12 +0000
Message-ID: <114375.r598888480@nixpkgs.nixlore.dev>
In-Reply-To: <114375@nixpkgs.nixlore.dev>
References: <114375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114375#pullrequestreview-598888480
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114375#issuecomment-786118660)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114375]$ ./results/scc/bin/scc --version
scc version 3.0.0
...ew/pr-114375]$ ./results/scc/bin/scc
───────────────────────────────────────────────────────────────────────────────
Language                 Files     Lines   Blanks  Comments     Code Complexity
───────────────────────────────────────────────────────────────────────────────
Nix                      20485   1913887   192777     66183  1654927      30088
Patch                     2527    144155    10441         0   133714          0
Shell                      527     23251     3724      2891    16636       2360
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
