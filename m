From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasabiwallet: 1.1.12.4 -> 1.1.12.5
Date: Sat, 27 Mar 2021 16:36:02 +0000
Message-ID: <116663.r622684164@nixpkgs.nixlore.dev>
In-Reply-To: <116663@nixpkgs.nixlore.dev>
References: <116663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116663#pullrequestreview-622684164
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116663#issuecomment-808758180)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116663]$ ./results/wasabiwallet/bin/wasabiwallet -h
2021-03-27 17:35:02 INFO        FileSystemBlockRepository (24)  .ctor finished in 2 milliseconds.
2021-03-27 17:35:02 INFO        Global (86)     .ctor finished in 16 milliseconds.
Usage: wassabee [OPTIONS]+
Launches Wasabi Wallet.

  -h, --help                 Displays help page and exit.
[...]
```

Update looks good to me. GUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
