From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-audit: 2.4.0 -> 2.5.0
Date: Fri, 27 Aug 2021 14:12:51 +0000
Message-ID: <135909.r740568486@nixpkgs.nixlore.dev>
In-Reply-To: <135909@nixpkgs.nixlore.dev>
References: <135909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135909#pullrequestreview-740568486
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/135909#issuecomment-907231183)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-135909]$ ./results/ssh-audit/bin/ssh-audit localhost
# general
(gen) banner: SSH-2.0-OpenSSH_8.6
(gen) software: OpenSSH 8.6
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
