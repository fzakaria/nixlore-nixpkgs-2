From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tilix doesn't build
Date: Tue, 08 Sep 2020 05:54:48 +0000
Message-ID: <97420.c688635127@nixpkgs.nixlore.dev>
In-Reply-To: <97420@nixpkgs.nixlore.dev>
References: <97420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97420#issuecomment-688635127
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Test compilable/issue19243.sh failed. The logged output:
impure path `/tmp/dmd_runht1Avb' used in link
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
```

https://github.com/NixOS/nixpkgs/blob/d8e5c6072a09b533a3c36326aae9ab53b8ac79f2/pkgs/build-support/bintools-wrapper/ld-wrapper.sh#L44-L45
