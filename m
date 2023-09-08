From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.python-rtmidi: Fix build on darwin
Date: Fri, 08 Sep 2023 02:37:47 +0000
Message-ID: <253772.c1710994879@nixpkgs.nixlore.dev>
In-Reply-To: <253772@nixpkgs.nixlore.dev>
References: <253772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253772#issuecomment-1710994879
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.python-rtmidi.aarch64-darwin and https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.python-rtmidi.x86_64-darwin, the regression is caused by upgrading from 1.4.9 to 1.5.4 dd7721acb7e24f24b0d84b7516b6fe2baa1bc85d.

https://github.com/SpotlightKid/python-rtmidi/blob/1.5.4/CHANGELOG.md#150-2023-05-23

```
Project infrastructure:

    Modernized project structure and build system (now used meson and mesonpep517) (#119).
```

Is this the real cause?
