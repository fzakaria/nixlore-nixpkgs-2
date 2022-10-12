From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 2.8.1 -> 2.8.2
Date: Wed, 12 Oct 2022 07:38:57 +0000
Message-ID: <195546.c1275725532@nixpkgs.nixlore.dev>
In-Reply-To: <195546@nixpkgs.nixlore.dev>
References: <195546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195546#issuecomment-1275725532
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some wired errors, looks like missing dependency or unpatched binaries?
```
[nix-shell:~/.cache/nixpkgs-review/pr-195546]$ ./results/baresip/bin/baresip 
baresip v2.8.2 Copyright (C) 2010 - 2022 Alfred E. Heggestad et al.
Local network addresses:
    enp0s25:  192.168.178.43
      wlan0:  192.168.178.114
      wlan0:  169.254.179.29
    enp0s25:  2a02:8071:3e86:5ea0:c364:fbcb:619f:a3a0
    enp0s25:  2a02:8071:3e86:5ea0:8634:97ff:fe24:4d9b
    enp0s25:  fe80::8634:97ff:fe24:4d9b
      wlan0:  2a02:8071:3e86:5ea0:2c0a:b3ff:fe91:38ac
      wlan0:  fe80::2c0a:b3ff:fe91:38ac
ua: adding SIP CA file: /etc/ssl/certs/ca-certificates.crt
ua: adding SIP CA path: 
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/stdio.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/stdio.so: cannot open shared object file: No such file or directory)
module stdio.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/g711.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/g711.so: cannot open shared object file: No such file or directory)
module g711.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/auconv.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/auconv.so: cannot open shared object file: No such file or directory)
module auconv.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/auresamp.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/auresamp.so: cannot open shared object file: No such file or directory)
module auresamp.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/alsa.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/alsa.so: cannot open shared object file: No such file or directory)
module alsa.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/uuid.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/uuid.so: cannot open shared object file: No such file or directory)
module uuid.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/stun.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/stun.so: cannot open shared object file: No such file or directory)
module stun.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/turn.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/turn.so: cannot open shared object file: No such file or directory)
module turn.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/ice.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/ice.so: cannot open shared object file: No such file or directory)
module ice.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/account.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/account.so: cannot open shared object file: No such file or directory)
module account.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/contact.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/contact.so: cannot open shared object file: No such file or directory)
module contact.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/debug_cmd.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/debug_cmd.so: cannot open shared object file: No such file or directory)
module debug_cmd.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/menu.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/menu.so: cannot open shared object file: No such file or directory)
module menu.so: No such file or directory [2]
dl: mod: /nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/netroam.so (/nix/store/hqx4c5sm0rmiprayn4jyryllsfx36g05-baresip-2.6.0/lib/baresip/modules/netroam.so: cannot open shared object file: No such file or directory)
module netroam.so: No such file or directory [2]
Populated 0 audio codecs
Populated 0 audio filters
Populated 0 video codecs
Populated 0 video filters
baresip is ready.
```
