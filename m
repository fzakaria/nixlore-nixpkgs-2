From: "igorgue" <igorgue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty: EGL: failed to get EGL display: Success
Date: Thu, 06 Jun 2024 14:48:40 +0000
Message-ID: <226566.c2152732383@nixpkgs.nixlore.dev>
In-Reply-To: <226566@nixpkgs.nixlore.dev>
References: <226566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226566#issuecomment-2152732383
X-GitHub-Login: igorgue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is happening again on arch... I had to ignore these packages:

```
warning: lib32-libva-mesa-driver: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
warning: lib32-mesa: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
warning: lib32-mesa-vdpau: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
warning: libva-mesa-driver: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
warning: mesa: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
warning: mesa-vdpau: ignoring package upgrade (1:24.1.0-1 => 1:24.1.1-1)
```

I use Nvidia beta drivers that got updated a day before though... I'm sure that's why as well but other than these libs, the driver finally works great on my 4070 mobile GPU.
