From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-mockery: 2.5.1 -> 2.7.4
Date: Sat, 20 Mar 2021 13:25:48 +0000
Message-ID: <116913.r616912444@nixpkgs.nixlore.dev>
In-Reply-To: <116913@nixpkgs.nixlore.dev>
References: <116913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116913#pullrequestreview-616912444
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116930#issuecomment-803311683)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116913]$ ./results/go-mockery/bin/mockery --all
20 Mar 21 14:14 CET INF Starting mockery dry-run=false version=v0.0.0-dev
20 Mar 21 14:14 CET INF Walking dry-run=false version=v0.0.0-dev
20 Mar 21 14:14 CET ERR Error parsing file error="'go list' driver requires 'go', but executable file not found in $PATH" dry-run=false version=v0.0.0-dev
20 Mar 21 14:14 CET ERR Error parsing file error="'go list' driver requires 'go', but executable file not found in $PATH" dry-run=false version=v0.0.0-dev
```

Update looks good to me. I guess that people who will use it will have `go` in their `$PATH`.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
