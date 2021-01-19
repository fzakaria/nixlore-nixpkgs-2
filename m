From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-2fa: 1.1.0 -> 1.2.0
Date: Tue, 19 Jan 2021 07:24:14 +0000
Message-ID: <109886.r570961782@nixpkgs.nixlore.dev>
In-Reply-To: <109886@nixpkgs.nixlore.dev>
References: <109886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109886#pullrequestreview-570961782
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109886#issuecomment-762653664)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-109886]$ ./results/go-2fa/bin/2fa -h
usage:
	2fa -add [-7] [-8] [-hotp] keyname
	2fa -list
[...]
```

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
