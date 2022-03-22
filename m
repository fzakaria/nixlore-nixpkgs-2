From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfsec: 1.2.1 -> 1.13.0
Date: Tue, 22 Mar 2022 11:05:11 +0000
Message-ID: <165229.r917045293@nixpkgs.nixlore.dev>
In-Reply-To: <165229@nixpkgs.nixlore.dev>
References: <165229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165229#pullrequestreview-917045293
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/165229#issuecomment-1075031222)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-165229]$ ./results/tfsec/bin/tfsec

  timings
  ──────────────────────────────────────────
  disk i/o             116.334µs

[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
