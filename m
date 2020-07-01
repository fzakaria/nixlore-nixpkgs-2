From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a2jmidid: fix compilation on aarch64-linux
Date: Wed, 01 Jul 2020 22:48:55 +0000
Message-ID: <91920.r441243243@nixpkgs.nixlore.dev>
In-Reply-To: <91920@nixpkgs.nixlore.dev>
References: <91920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91920#pullrequestreview-441243243
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits need squashed together, shouldn't be separate
* [x] Builds fine locally
* [x] Doesn't run cleanly locally, probably b/c I don't have the proper hardware?? Log:
```
[nix-shell:~/.cache/nixpkgs-review/pr-91920]$ a2jmidid
Directory "/home/.../.log" does not exist. Creating...
Directory "/home/.../.log/a2j" does not exist. Creating...
Directory "/home/.../.config/a2j" does not exist. Creating...
JACK MIDI <-> ALSA sequencer MIDI bridge, version 8 () built on Wed Dec 31 19:00:00 1969
Copyright 2006,2007 Dmitry S. Baikov
Copyright 2007,2008,2009,2011,2012 Nedko Arnaudov

Bridge starting...
Using JACK server 'default'
Hardware ports will not be exported.
ALSA lib seq_hw.c:466:(snd_seq_hw_open) open /dev/snd/seq failed: No such file or directory
ERROR: a2j_new: failed to open alsa seq
ERROR: a2j_start: a2j_new() failed.
```
