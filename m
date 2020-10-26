From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.12 -> 19.03.13
Date: Mon, 26 Oct 2020 14:31:24 +0000
Message-ID: <101752.c716585310@nixpkgs.nixlore.dev>
In-Reply-To: <101752@nixpkgs.nixlore.dev>
References: <101752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101752#issuecomment-716585310
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/5g9ann65lipv0qvg0smyvkybhc36s18f-docker-containerd-19.03.13.drv' failed with exit code 1; last 10 log lines:
  Perhaps you should add the directory containing `libseccomp.pc'
  to the PKG_CONFIG_PATH environment variable
  No package 'libseccomp' found
  Package libseccomp was not found in the pkg-config search path.
  Perhaps you should add the directory containing `libseccomp.pc'
  to the PKG_CONFIG_PATH environment variable
  No package 'libseccomp' found
  pkg-config: exit status 1
  make: *** [Makefile:188: bin/containerd] Error 2
  builder for '/nix/store/5g9ann65lipv0qvg0smyvkybhc36s18f-docker-containerd-19.03.13.drv' failed with exit code 2
cannot build derivation '/nix/store/sp0zrq59jrv3v0fkac2mnggkg5l6wbw9-docker-19.03.13.drv': 1 dependencies couldn't be built
```
