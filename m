From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-frog: 1.3.0 -> 1.4.1
Date: Tue, 22 Aug 2023 17:13:21 +0000
Message-ID: <250656.c1688605606@nixpkgs.nixlore.dev>
In-Reply-To: <250656@nixpkgs.nixlore.dev>
References: <250656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250656#issuecomment-1688605606
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting following error when trying to run
```
Traceback (most recent call last):
  File "/nix/store/sm3ncjvb2ymh350smql0dapi07p9x2m1-gnome-frog-1.4.1/bin/.frog-wrapped", line 60, in <module>
    from frog import main
  File "/nix/store/sm3ncjvb2ymh350smql0dapi07p9x2m1-gnome-frog-1.4.1/lib/python3.10/site-packages/frog/__init__.py", line 7, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/n6pisyfk7fagfhlqml69f7i39l6s9fp9-python3.10-pygobject-3.44.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
Tried it in nixpkgs-review and in my native shell
