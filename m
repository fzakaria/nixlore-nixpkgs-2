From: "Nebucatnetzer" <Nebucatnetzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Tue, 16 Dec 2025 22:13:42 +0000
Message-ID: <225743.c3662637726@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-3662637726
X-GitHub-Login: Nebucatnetzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Intel MIPI Camera means you're using the older V4L2 interface, and the libcamera bump doesn't affect that so it'll probably still be broken.
> 
> You can list libcamera devices with `cam -l`. I get this output:
> 
> ```
> Available cameras:
> 1: 'ov02e10' (\_SB_.PC00.LNK1)
> ```
> 
> My camera model is ov02e10 but yours will likely be different. Whatever it's called, it should show up in Firefox with the same name when `media.webrtc.camera.allow-pipewire` is on.

Okay, yeah I guess then it isn't working yet on my system.
`cam -l` only sees the external camera.
