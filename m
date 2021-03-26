From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.minidump: 0.0.15 -> 0.0.16
Date: Fri, 26 Mar 2021 11:37:40 +0000
Message-ID: <117683.r622038160@nixpkgs.nixlore.dev>
In-Reply-To: <117683@nixpkgs.nixlore.dev>
References: <117683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117683#pullrequestreview-622038160
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117683#issuecomment-808143291)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117683]$ ./results/python38Packages.minidump/bin/minidump 
usage: minidump [-h] [-v] [-i] [--header] [--modules] [--threads] [--memory] [--sysinfo] [--comments] [--exception] [--handles] [--misc] [--all] [-r READ_ADDR] [-s READ_SIZE] minidumpfile
minidump: error: the following arguments are required: minidumpfile
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
