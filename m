From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/py-air-control: init
Date: Wed, 09 Dec 2020 21:03:29 +0000
Message-ID: <106067.c742049511@nixpkgs.nixlore.dev>
In-Reply-To: <106067@nixpkgs.nixlore.dev>
References: <106067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106067#issuecomment-742049511
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added tests. They will fail until the `py-air-control-exporter` package is updated to 0.2.0.

Edit: the package was updated and the tests now pass.

@WilliButz: Is there a way to trigger these new tests in CI?

Here's the way I ran them:
```
nix-build -vA pkgs.nixosTests.prometheus-exporters.py-air-control
```
