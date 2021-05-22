From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Since 20.09(?) Pulseaudio in KDE Plasma really hard to use with Bluetooth: need to kill pulseaudio, unmute, and since recently high fidelity output not available anymore
Date: Sat, 22 May 2021 08:09:41 +0000
Message-ID: <123784.c846372764@nixpkgs.nixlore.dev>
In-Reply-To: <123784@nixpkgs.nixlore.dev>
References: <123784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123784#issuecomment-846372764
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people interested, note that pipewire seems to solve all these issues (and is has much more bluetooth profiles, jack support is transparent... just great) :
![image](https://user-images.githubusercontent.com/2164118/119219388-a006a800-bae5-11eb-9851-99abb812ef49.png)

~~However, it's not yet perfect: the audio keys does not work anymore (so I need to use pavucontrol to change volume), and (at least in KDE) the systray volume icon is gone.~~
EDIT: installing plasma-pa (kmix may also work) solve both of these two issues. As explained [here](https://github.com/NixOS/nixpkgs/issues/102547), `plasma-pa` is now added automatically [since today](https://github.com/NixOS/nixpkgs/pull/123211). Also, to get `pactl` commands, you can install `pavucontrol` as a package, is should not interfere with pipewire.
