From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.curtsies: 0.3.5 -> 0.3.7
Date: Sat, 02 Oct 2021 19:16:37 +0000
Message-ID: <139689.c932806961@nixpkgs.nixlore.dev>
In-Reply-To: <139689@nixpkgs.nixlore.dev>
References: <139689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139689#issuecomment-932806961
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bpython crashes on nixos
```ShellSession
[nix-shell:~/.cache/nixpkgs-review/pr-139689]$ bpython
Traceback (most recent call last):
  File "/nix/store/lmk9zckybpnscpdiw0jd8w15266inrsa-python3.8-bpython-0.21/bin/.bpython-wrapped", line 6, in <module>
    from bpython.curtsies import main
  File "/nix/store/4jd9pqxj7rp41hgpdhjp4awwpk8ssdr1-python3.9-bpython-0.21/lib/python3.9/site-packages/bpython/curtsies.py", line 5, in <module>
    import curtsies
  File "/nix/store/9fgc15yzgl6h2daji3ipgqf207lcrfyb-python3.9-curtsies-0.3.7/lib/python3.9/site-packages/curtsies/__init__.py", line 4, in <module>
    from .window import FullscreenWindow, CursorAwareWindow
  File "/nix/store/9fgc15yzgl6h2daji3ipgqf207lcrfyb-python3.9-curtsies-0.3.7/lib/python3.9/site-packages/curtsies/window.py", line 26, in <module>
    from .formatstring import fmtstr, FmtStr
  File "/nix/store/9fgc15yzgl6h2daji3ipgqf207lcrfyb-python3.9-curtsies-0.3.7/lib/python3.9/site-packages/curtsies/formatstring.py", line 25, in <module>
    from cwcwidth import wcswidth, wcwidth
  File "/nix/store/zszg0qgn0sh1kz1hj543sqv1z1dznqvv-python3.9-cwcwidth-0.1.4/lib/python3.9/site-packages/cwcwidth/__init__.py", line 32, in <module>
    from ._impl import wcwidth, wcswidth
ModuleNotFoundError: No module named 'cwcwidth._impl'
```
