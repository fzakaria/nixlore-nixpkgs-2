From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: 15.35.7 -> 15.37.8
Date: Mon, 22 Aug 2022 15:14:31 +0000
Message-ID: <184729.c1222500497@nixpkgs.nixlore.dev>
In-Reply-To: <184729@nixpkgs.nixlore.dev>
References: <184729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184729#issuecomment-1222500497
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably minor issue
```
[nix-shell:~/.cache/nixpkgs-review/pr-184729]$ ./results/teamviewer/bin/teamviewer

Init...
xprop: /nix/store/qjgj2642srlbr59wwdihnn66sw97ming-glibc-2.33-123/lib/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/mgpraiawrf5gijgi2dgi5lhj9954i7vn-libX11-1.7.2/lib/libX11.so.6)
CheckCPU: SSE2 support: yes
Checking setup...
Launching TeamViewer ...
Launching TeamViewer GUI ...
```
