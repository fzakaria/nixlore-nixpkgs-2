From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Frog cannot launch
Date: Sat, 27 Aug 2022 13:20:50 +0000
Message-ID: <188331.c1229191897@nixpkgs.nixlore.dev>
In-Reply-To: <188331@nixpkgs.nixlore.dev>
References: <188331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188331#issuecomment-1229191897
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it on my end gives me another error:
```
bt1cn@NixTop:~
↪ nix-shell -I nixpkgs=channel:nixos-unstable -p gnome-frog

[nix-shell:~]$ frog
Traceback (most recent call last):
  File "/nix/store/wwnp7r7k7rbwlc2vjp59x2cgwzi3mvy5-gnome-frog-1.1.3/bin/.frog-wrapped", line 60, in <module>
    from frog import main
  File "/nix/store/wwnp7r7k7rbwlc2vjp59x2cgwzi3mvy5-gnome-frog-1.1.3/lib/python3.10/site-packages/frog/main.py", line 34, in <module>
    gi.require_version('Gtk', '4.0')
  File "/nix/store/6vcggmcwn0azvl6wnzls678m3ipapca4-python3.10-pygobject-3.42.2/lib/python3.10/site-packages/gi/__init__.py", line 126, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available
```
