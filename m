From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update all skaware packages (s6, s6-rc, execline etc)
Date: Fri, 22 Jan 2021 09:18:06 +0000
Message-ID: <110381.c765260291@nixpkgs.nixlore.dev>
In-Reply-To: <110381@nixpkgs.nixlore.dev>
References: <110381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110381#issuecomment-765260291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the error:

```
Making compile/host/vc-switch
/nix/store/wcz8lsibkw2nikdb0bjl22p75lfwahzr-binutils-2.35.1/bin/ld: ./compile/host/vc-switch.o: in function `main':
vc-switch-linux.c:(.text.startup+0x182): undefined reference to `pathexec0'
collect2: error: ld returned 1 exit status

Making include/fdtools.h

Making library/fdtools.a
```
