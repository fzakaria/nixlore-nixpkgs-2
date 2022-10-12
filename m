From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Wed, 12 Oct 2022 12:50:55 +0000
Message-ID: <191357.c1276124184@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1276124184
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got into journal, found weird errors like this, even though there's plenty of free memory:

```
Oct 12 12:45:11 nixos-raspi-4 xsession[1106]: DRM_IOCTL_MODE_CREATE_DUMB failed: Cannot allocate memory
```

and core dumps for `kwin_x11` and `plasma-remotecontrollers`. It might be something specific to RPi though.
