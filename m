From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlint: 0.18.0 -> 0.19.0
Date: Thu, 09 Mar 2023 08:52:29 +0000
Message-ID: <220239.r1332273431@nixpkgs.nixlore.dev>
In-Reply-To: <220239@nixpkgs.nixlore.dev>
References: <220239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220239#pullrequestreview-1332273431
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/220239#issuecomment-1461562613)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
ew/pr-220239]$ ./results/gitlint/bin/gitlint --help
Usage: gitlint [OPTIONS] COMMAND [ARGS]...

  Git lint tool, checks your git commit messages for styling issues
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
