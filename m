From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pympress: 1.6.3 -> 1.7.0
Date: Tue, 06 Sep 2022 19:39:37 +0000
Message-ID: <147046.c1238575502@nixpkgs.nixlore.dev>
In-Reply-To: <147046@nixpkgs.nixlore.dev>
References: <147046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147046#issuecomment-1238575502
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

When I try to run the binary, I get this:
```
~/C/N/nixpkgs   *…  ./result/bin/pympress                                                                                                                                                                                               
Traceback (most recent call last):
  File "/nix/store/gdk8dm82x0g9d3dhhrcbp0cxy4bhr4b4-pympress-1.7.2/bin/..pympress-wrapped-wrapped", line 6, in <module>
    from pympress.__main__ import main
  File "/nix/store/gdk8dm82x0g9d3dhhrcbp0cxy4bhr4b4-pympress-1.7.2/lib/python3.10/site-packages/pympress/__main__.py", line 84, in <module>
    gi.require_version('Gtk', '3.0')
  File "/nix/store/6vcggmcwn0azvl6wnzls678m3ipapca4-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
How can I fix this?
