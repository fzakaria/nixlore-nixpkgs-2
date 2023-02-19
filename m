From: "merura" <merura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 4.6.2 -> 4.6.3
Date: Sun, 19 Feb 2023 13:55:43 +0000
Message-ID: <216598.c1435995805@nixpkgs.nixlore.dev>
In-Reply-To: <216598@nixpkgs.nixlore.dev>
References: <216598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216598#issuecomment-1435995805
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made it to work:
```commandline
$ LD_LIBRARY_PATH=/nix/store/k88zxp7cvd5gpharprhg9ah0vhz2asq7-gcc-12.2.0-lib/lib/libstdc++.so.6 telegram-desktop -workdir ~/tmp
```
