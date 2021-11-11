From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go test broken, cannot find crt1.o and crti.o
Date: Thu, 11 Nov 2021 18:49:21 +0000
Message-ID: <115205.c966542222@nixpkgs.nixlore.dev>
In-Reply-To: <115205@nixpkgs.nixlore.dev>
References: <115205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115205#issuecomment-966542222
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
../result/bin/go test
# runtime/cgo
cgo: exec gcc: exec: "gcc": executable file not found in $PATH
```

the go binary would have to be wrapped with `gcc` in path and in `LD_LIBRARY_PATH`
