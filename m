From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-musicbox-webclient: 2.4.0 -> 3.1.0
Date: Sun, 25 Oct 2020 22:41:50 +0000
Message-ID: <101702.r516404490@nixpkgs.nixlore.dev>
In-Reply-To: <101702@nixpkgs.nixlore.dev>
References: <101702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101702#pullrequestreview-516404490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be set ``platforms.unix``.

```
Project name: gst-plugins-bad
  Project version: 1.16.2
  Using 'CC_FOR_BUILD' from environment with value: 'clang'

  meson.build:1:0: ERROR: Compiler clang can not compile programs.

  A full log can be found at /private/var/folders/r4/k85s52jx3555ckj0wty615s00000gp/T/nix-build-gst-plugins-bad-1.16.2.drv-0/gst-plugins-bad-1.16.2/build/meson-logs/meson-log.txt
cannot build derivation '/nix/store/3mkhrp4njhm64z4amkfz0965r43sv8if-mopidy-3.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8q7pgahzsxzqx7ypn0v95dkxxqa4zwdl-mopidy-musicbox-webclient-3.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yaf4hwf5wvqf54c6cs98azrhwldas48d-env.drv': 1 dependencies couldn't be built
```
