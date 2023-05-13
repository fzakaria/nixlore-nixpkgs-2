From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sish: 2.8.1 -> 2.9.2
Date: Sat, 13 May 2023 09:34:41 +0000
Message-ID: <231636.c1546607763@nixpkgs.nixlore.dev>
In-Reply-To: <231636@nixpkgs.nixlore.dev>
References: <231636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231636#issuecomment-1546607763
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
$ ./result/bin/sish --admin-console
panic: runtime error: invalid memory address or nil pointer dereference
[signal SIGSEGV: segmentation violation code=0x1 addr=0x20 pc=0xb07d6d]

goroutine 1 [running]:
github.com/antoniomika/sish/utils.loadKeys.func2({0xcada41, 0xf}, {0x0, 0x0}, {0xdd22a0?, 0xc000435f80})
	github.com/antoniomika/sish/utils/utils.go:418 +0x4d
path/filepath.WalkDir({0xcada41, 0xf}, 0xc000543b70)
	path/filepath/path.go:533 +0x50
github.com/antoniomika/sish/utils.loadKeys()
	github.com/antoniomika/sish/utils/utils.go:417 +0xb0
github.com/antoniomika/sish/utils.WatchKeys()
[...]
```
