From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor rabbitvcs
Date: Sun, 06 Dec 2020 12:15:07 +0000
Message-ID: <102378.c739494425@nixpkgs.nixlore.dev>
In-Reply-To: <102378@nixpkgs.nixlore.dev>
References: <102378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102378#issuecomment-739494425
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails for me with:

```
builder for '/nix/store/sbyd6kjkpdvzhmaqgg9h22xyi3cc5sxa-pycxx-7.1.4.tar.gz.drv' failed with exit code 1; last 10 log lines:
  100   355  100   355    0     0     25      0  0:00:14  0:00:13  0:00:01   449
  100   154  100   154    0     0     10      0  0:00:15  0:00:14  0:00:01    10
  100   359  100   359    0     0     22      0  0:00:16  0:00:15  0:00:01   600
  100   138  100   138    0     0      8      0  0:00:17  0:00:15  0:00:02     8
  100   355  100   355    0     0     19      0  0:00:18  0:00:17  0:00:01   437
  100   154  100   154    0     0      8      0  0:00:19  0:00:18  0:00:01     8
  100   359  100   359    0     0     18      0  0:00:19  0:00:19 --:--:--   534
  100   138  100   138    0     0      6      0  0:00:23  0:00:20  0:00:03     6
  curl: (47) Maximum (20) redirects followed
  error: cannot download pycxx-7.1.4.tar.gz from any mirror
```

Probably happens only on my machine.
