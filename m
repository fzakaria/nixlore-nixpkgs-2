From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox Coredump wayland nvidia
Date: Wed, 23 Nov 2022 17:16:53 +0000
Message-ID: <202560.c1325413030@nixpkgs.nixlore.dev>
In-Reply-To: <202560@nixpkgs.nixlore.dev>
References: <202560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202560#issuecomment-1325413030
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's a recent regression for you, perhaps using the xwayland variant helps you? I believe you can try by running `MOZ_ENABLE_WAYLAND=0 firefox`

Hi just tried and it still coredumps, both give the issue with the gpu:

```console
[jrgiacone@nixos:~]$ firefox
[GFX1-]: No GPUs detected via PCI
[GFX1-]: glxtest: process failed (received signal 11)
```

confirmed via about:support that it is running in xwayland
