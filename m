From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotop: 4.0.1 -> 4.1.0
Date: Wed, 27 Jan 2021 14:33:31 +0000
Message-ID: <110933.r577397843@nixpkgs.nixlore.dev>
In-Reply-To: <110933@nixpkgs.nixlore.dev>
References: <110933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110933#pullrequestreview-577397843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/110933#issuecomment-768321367)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-110933]$ ./results/gotop/bin/gotop -V
2021/01/27 15:27:34 gopsutil reports Number of warnings: 1
2021/01/27 15:27:34 gopsutil reports Number of warnings: 1
gotop 0.0.0 (Hadean)
[...]
```

Looks good to me. We could consider to set the [current release](https://github.com/xxxserxxx/gotop/blob/master/cmd/gotop/main.go#L48) which would make `-V` more meaningful.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
