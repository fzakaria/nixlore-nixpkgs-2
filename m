From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fix font fallout from extraPostFetch -> postFetch
Date: Fri, 12 Aug 2022 14:45:18 +0000
Message-ID: <175381.c1213194872@nixpkgs.nixlore.dev>
In-Reply-To: <175381@nixpkgs.nixlore.dev>
References: <175381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175381#issuecomment-1213194872
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this also broke `ia-writer-duospace`:

```
       > trying https://github.com/iaolo/iA-Fonts/archive/55edf60f544078ab1e14987bc67e9029a200e0eb.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > 100 1643k    0 1643k    0     0  1944k      0 --:--:-- --:--:-- --:--:-- 8936k
       > unpacking source archive /build/55edf60f544078ab1e14987bc67e9029a200e0eb.tar.gz
       > tar (child): /build/file: Cannot open: No such file or directory
       > tar (child): Error is not recoverable: exiting now
       > tar: Child returned status 2
       > tar: Error is not recoverable: exiting now
```
