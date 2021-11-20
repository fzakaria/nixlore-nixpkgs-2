From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmTools: set msize to 128KiB
Date: Sat, 20 Nov 2021 20:02:19 +0000
Message-ID: <146783.c974704064@nixpkgs.nixlore.dev>
In-Reply-To: <146783@nixpkgs.nixlore.dev>
References: <146783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146783#issuecomment-974704064
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rg --pcre2 'memorySize' | rg --pcre2 '\d+(\d+)' --only-matching | sort | uniq -c
     43 1024
      4 128
      1 1300
      3 1536
      3 2000
      2 2046
     10 2047
     15 2048
      5 256
      1 3000
      1 386
      5 4096
      2 500
     10 512
      1 5120
      1 64
      1 686
      8 768
```
