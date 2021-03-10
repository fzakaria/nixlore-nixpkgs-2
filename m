From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yamllint: 1.25.0 -> 1.26.0
Date: Wed, 10 Mar 2021 08:40:24 +0000
Message-ID: <115721.r608453159@nixpkgs.nixlore.dev>
In-Reply-To: <115721@nixpkgs.nixlore.dev>
References: <115721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115721#pullrequestreview-608453159
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115721#issuecomment-795087606)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-115721]$ ./results/yamllint/bin/yamllint test.yaml 
test.yaml
  2:13      error    too many spaces after colon  (colons)
  [...]
  17:17     error    too many spaces after colon  (colons)
  18:6      error    syntax error: expected <block end>, but found '<block mapping start>' (syntax)
  18:16     error    too many spaces after colon  (colons)
  19:1      error    too many blank lines (1 > 0)  (empty-lines)
```
Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
