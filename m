From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 13:19:36 +0000
Message-ID: <196263.c1279968613@nixpkgs.nixlore.dev>
In-Reply-To: <196263@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#issuecomment-1279968613
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching to `libva-minimal`, there's no longer any x11/wayland dependencies. This is about as small as its going to get unless I start removing headless features.

```
/nix/store/9dyffcdc3wd7b8v0jgjpsvcwavrvzr04-ffmpeg-5.1.2-man	   1.3M
/nix/store/fxfwfbi4li1z4x9ppc4igi4vpbdayjgp-ffmpeg-4.4.2-bin	 156.5M
/nix/store/h13zc0ds6af1fix1zs45w0m0k7rrblgn-ffmpeg-4.4.2-man	   1.2M
/nix/store/ry2rg145vr982vd8fr5qm2cg6xvqk0qk-ffmpeg-5.1.2-bin	 156.9M
```
