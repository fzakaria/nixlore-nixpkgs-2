From: "lelongg" <lelongg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Wed, 02 Mar 2022 21:18:28 +0000
Message-ID: <160782.c1057401365@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1057401365
X-GitHub-Login: lelongg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lelongg I have added `wrapGAppsHook`, does it make a difference?

Nop, same same

```
nix-shell --pure -p nixFlakes cacert --run 'NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:Leixb/nixpkgs/ac4965ac3a5012d733c440469bb870725bffa6a4#rustdesk'
error: builder for '/nix/store/yi5ll6nyd7k08vf1hlg1dqh82j48awny-rustdesk.drv' failed with exit code 2;
       last 10 log lines:
       > source root is source
       > patching sources
       > configuring
       > no configure script, doing nothing
       > building
       > no Makefile, doing nothing
       > glibPreInstallPhase
       > installing
       > install flags: SHELL=/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash gsettingsschemadir=/nix/store/csf9fjl0hd8qri6vmd0dfy97clhfvns7-rustdesk/share/gsettings-schemas/rustdesk/glib-2.0/schemas/ install
       > make: *** No rule to make target 'install'.  Stop.
       For full logs, run 'nix log /nix/store/yi5ll6nyd7k08vf1hlg1dqh82j48awny-rustdesk.drv'.
```

The flake works however
