From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio sound does not work in Electron apps
Date: Mon, 07 Feb 2022 19:19:21 +0000
Message-ID: <158474.c1031827983@nixpkgs.nixlore.dev>
In-Reply-To: <158474@nixpkgs.nixlore.dev>
References: <158474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158474#issuecomment-1031827983
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos unstable, I'm getting the same issue just running `amixer`, which is an ALSA tool:
```
$ amixer
ALSA lib control.c:1464:(snd_ctl_open_conf) Unknown field libs
amixer: Mixer attach default error: Invalid argument
```
ping @fps @L-as @AndersonTorres as you maintain some ALSA parts
