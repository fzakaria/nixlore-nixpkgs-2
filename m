From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncio-mqtt: 0.9.1 -> 0.10.0
Date: Wed, 21 Jul 2021 11:14:56 +0000
Message-ID: <130855.c884109176@nixpkgs.nixlore.dev>
In-Reply-To: <130855@nixpkgs.nixlore.dev>
References: <130855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130855#issuecomment-884109176
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130855` at b9c4bdb4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- home-assistant

  4 packages built successfully:

- python38Packages.asyncio-mqtt
- python38Packages.python-openzwave-mqtt
- python39Packages.asyncio-mqtt
- python39Packages.python-openzwave-mqtt

  1 suggestion:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/asyncio_mqtt/default.nix:7:3:
```
  |
7 | , pytestCheckHook
  |   ^
```
