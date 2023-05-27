From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.64c -> 4.06c
Date: Sat, 27 May 2023 00:35:22 +0000
Message-ID: <234326.c1565105972@nixpkgs.nixlore.dev>
In-Reply-To: <234326@nixpkgs.nixlore.dev>
References: <234326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234326#issuecomment-1565105972
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed these lines in the build log:
```
substituteStream(): WARNING: pattern '../qemu-mode/unsigaction/unsigaction32.so' doesn't match anything in file 'test/test-qemu-mode.sh'
substituteStream(): WARNING: pattern '../qemu-mode/unsigaction/unsigaction64.so' doesn't match anything in file 'test/test-qemu-mode.sh'
```
