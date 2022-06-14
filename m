From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Tue, 14 Jun 2022 19:55:28 +0000
Message-ID: <91218.c1155652065@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1155652065
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By setting "WebRTC PipeWire support" it used to work with a 1920x1200 resolution. I then changed to a monitor with resolution of 3440x1440 and hit the bug mentioned  here [Corrupted image in Screen sharing on wayland with WebRTC PipeWire enabled on ultrawide resolution](https://bugs.chromium.org/p/chromium/issues/detail?id=1333304&q=display%20resolution%20webrtc%20pipewire%20capturer&can=2)

I'm using

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.05 (Quokka), 22.05.538.d9794b04bff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
which has `chrome` and `chromium` at  Version 102.0.5005.61 (Official Build) (64-bit).
