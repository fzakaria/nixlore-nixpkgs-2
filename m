From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a2jmidid: fix compilation on aarch64-linux
Date: Fri, 07 Aug 2020 06:15:07 +0000
Message-ID: <91920.r463058499@nixpkgs.nixlore.dev>
In-Reply-To: <91920@nixpkgs.nixlore.dev>
References: <91920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91920#pullrequestreview-463058499
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] working on a RPi 4:
````
[root@dca63203d971:~]# /nix/store/pvc43db7p1scq2z5zjl7c8hlz2x3xwp9-a2jmidid-8/bin/a2jmidid
Directory "/root/.log" does not exist. Creating...
Directory "/root/.log/a2j" does not exist. Creating...
Directory "/root/.config/a2j" does not exist. Creating...
JACK MIDI <-> ALSA sequencer MIDI bridge, version 8 () built on Thu Jan  1 00:00:01 1970
Copyright 2006,2007 Dmitry S. Baikov
Copyright 2007,2008,2009,2011,2012 Nedko Arnaudov

Bridge starting...
Using JACK server 'default'
Hardware ports will not be exported.
Bridge started
Press ctrl-c to stop the bridge
port created: Midi Through [14] (capture): Midi Through Port-0
port created: Midi Through [14] (playback): Midi Through Port-0
```

Reviewed-by: 0x4A6F <0x4A6F@users.noreply.github.com>
