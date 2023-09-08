From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-frog: 1.3.0 -> 1.4.2
Date: Fri, 08 Sep 2023 22:23:12 +0000
Message-ID: <254034.c1712289569@nixpkgs.nixlore.dev>
In-Reply-To: <254034@nixpkgs.nixlore.dev>
References: <254034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254034#issuecomment-1712289569
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit
```
Traceback (most recent call last):
  File "/nix/store/qhbx8l4aa78s0h7qra4sv36xjjzgjh1g-gnome-frog-1.4.2/bin/.frog-wrapped", line 60, in <module>
    from frog import main
  File "/nix/store/qhbx8l4aa78s0h7qra4sv36xjjzgjh1g-gnome-frog-1.4.2/lib/python3.10/site-packages/frog/__init__.py", line 7, in <module>
    gi.require_version('Gst', '1.0')
  File "/nix/store/mmdp5nsyygdxi0xhfjgirrm1sfsh45ha-python3.10-pygobject-3.44.1/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gst not available
```
as well
