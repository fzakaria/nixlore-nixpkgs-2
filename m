From: "v3eil" <v3eil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Thu, 14 Jul 2022 07:50:40 +0000
Message-ID: <139728.c1184115769@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1184115769
X-GitHub-Login: v3eil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any fix for this?

insync start --no-daemon
Traceback (most recent call last):
  File "insync.py", line 19, in <module>
  File "site-packages/click/core.py", line 829, in __call__
  File "site-packages/click/core.py", line 782, in main
  File "site-packages/click/core.py", line 1259, in invoke
  File "site-packages/click/core.py", line 1066, in invoke
  File "site-packages/click/core.py", line 610, in invoke
  File "idesklinux/cli.py", line 87, in start
  File "/usr/local/lib/python3.7/site-packages/PyInstaller/loader/pyimod03_importers.py", line 627, in exec_module
  File "idesklinux/main.py", line 11, in <module>
  File "/usr/local/lib/python3.7/site-packages/PyInstaller/loader/pyimod03_importers.py", line 627, in exec_module
  File "idesklinux/platui_impl.py", line 7, in <module>
ImportError: /nix/store/41ms51yaqhqwfp83z8dms55g4abfzihp-insync-3.3.5.40925/lib/insync/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/z8hz4nlh48niad995hs4w33wwryc3lkr-qtbase-5.15.3/lib/libQt5Widgets.so.5)
[2847] Failed to execute script insync
