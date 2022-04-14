From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple python-based applications broke on nixos-unstable within the past two weeks.
Date: Thu, 14 Apr 2022 22:54:37 +0000
Message-ID: <168504.c1099699012@nixpkgs.nixlore.dev>
In-Reply-To: <168504@nixpkgs.nixlore.dev>
References: <168504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168504#issuecomment-1099699012
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please reread the error description more carefully. It says the programs fail at runtime, not build time. I fixed whipper in #168634 and pinged you for tauon, not without reason.
```
❯ ./result/bin/tauon
Dev mode, ignoring single instancing
No previous window state
Tauon Music Box v7.1.3
Copyright 2015-2022 Taiko2k captain.gxj@gmail.com

Window size: [1120, 600]
GTK theme is: adwaita
Running from installed location
User files location: /home/hexa/.local/share/TauonMusicBox
Clearing old cache directory
/home/hexa/.cache/TauonMusicBox
Install directory: /nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/share/tauon
Warning: Python module natsort not found
Traceback (most recent call last):
  File "/nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/bin/.tauon-wrapped", line 247, in <module>
    exec(main)
  File "/nix/store/pis9mnrqlx177pkbfws8msv45r7i0372-tauon-7.1.3/share/tauon/t_modules/t_main.py", line 746, in <module>
    import mutagen
ModuleNotFoundError: No module named 'mutagen'
