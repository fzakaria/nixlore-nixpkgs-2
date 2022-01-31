From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No audio in qutebrowser, amixer error
Date: Mon, 31 Jan 2022 17:21:46 +0000
Message-ID: <157546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157546
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Not sure when the started occuring, but my volume control (amixer) and audio in qutebrowser stopped working. Applications like spotify and mpv still have audio. I switched to pamixer and that fixed my volume controller, but I still have no audio in qutebrowser.

*insert audio not working on linux meme here*

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `amixer`

output: 

```
ALSA lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
amixer: Mixer attach default error: Invalid argument
```

I'm on nixpkgs/nixos-unstable @ 5bb20f9dc70e9ee16e21cc404b6508654931ce41

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157546
