From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mavproxy: 1.8.52 -> 1.8.53
Date: Sun, 14 Aug 2022 12:11:14 +0000
Message-ID: <186360.c1214356958@nixpkgs.nixlore.dev>
In-Reply-To: <186360@nixpkgs.nixlore.dev>
References: <186360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186360#issuecomment-1214356958
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lopsided98 When trying to run some scripts or binaries I get following errors:
```
[nix-shell:~/.cache/nixpkgs-review/pr-186360]$ ./results/mavproxy/bin/mp_slipmap.py 
Traceback (most recent call last):
  File "/nix/store/gnx1i6knn55mn9ydxcvzpxpfikzyfamh-MAVProxy-1.8.53/bin/.mp_slipmap.py-wrapped", line 14, in <module>
    import cv2
ModuleNotFoundError: No module named 'cv2'

[nix-shell:~/.cache/nixpkgs-review/pr-186360]$ ./results/mavproxy/bin/mp_tile.py 
Traceback (most recent call last):
  File "/nix/store/gnx1i6knn55mn9ydxcvzpxpfikzyfamh-MAVProxy-1.8.53/bin/.mp_tile.py-wrapped", line 30, in <module>
    import cv2
ModuleNotFoundError: No module named 'cv2'
```
