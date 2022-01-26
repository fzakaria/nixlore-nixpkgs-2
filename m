From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnstake: 0.0.2 -> 0.1.0
Date: Wed, 26 Jan 2022 08:12:56 +0000
Message-ID: <156447.r863210552@nixpkgs.nixlore.dev>
In-Reply-To: <156447@nixpkgs.nixlore.dev>
References: <156447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156447#pullrequestreview-863210552
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/156447#issuecomment-1021959213)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-156447]$ ./results/dnstake/bin/dnstake 

  ·▄▄▄▄   ▐ ▄ .▄▄ ·▄▄▄▄▄ ▄▄▄· ▄ •▄ ▄▄▄ .
  ██▪ ██ •█▌▐█▐█ ▀.•██  ▐█ ▀█ █▌▄▌▪▀▄.▀·
  ▐█· ▐█▌▐█▐▐▌▄▀▀▀█▄▐█.▪▄█▀▀█ ▐▀▀▄·▐▀▀▪▄
  ██. ██ ██▐█▌▐█▄▪▐█▐█▌·▐█ ▪▐▌▐█.█▌▐█▄▄▌
  ▀▀▀▀▀• ▀▀ █▪ ▀▀▀▀ ▀▀▀  ▀  ▀ ·▀  ▀ ▀▀▀

        (c) pwnesia.org — v0.0.1

[FTL] No input target provided
[...]
```

Change looks good to me. Hard-coded release is a upstream issue.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
