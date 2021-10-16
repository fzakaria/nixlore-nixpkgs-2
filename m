From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PySide2 cannot use material style, import URI contains nix store path
Date: Sat, 16 Oct 2021 11:02:42 +0000
Message-ID: <111501.c944898142@nixpkgs.nixlore.dev>
In-Reply-To: <111501@nixpkgs.nixlore.dev>
References: <111501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111501#issuecomment-944898142
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

broken with the latest [main.py](https://doc.qt.io/qtforpython/_downloads/63044c6135ff9f549e8ff800a8b2a856/main.py)

> ```Traceback (most recent call last):```
> ```File "main.py", line 46, in <module>```
> ```from PySide2.QtQml import QQmlApplicationEngine, QmlElement```
> ```ImportError: cannot import name 'QmlElement' from 'PySide2.QtQml' (/nix/store/hswds2d2j78ryj2m8443f9idf6sri2sn-python3-3.9.6-env/lib/python3.9/site-packages/PySide2/QtQml.cpython-39-x86_64-linux-gnu.so)```
maybe we should just use PySide6 ...

edit: PySide6 requires [qt6](https://github.com/NixOS/nixpkgs/issues/108008)
