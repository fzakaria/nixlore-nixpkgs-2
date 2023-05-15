From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Mon, 15 May 2023 09:24:26 +0000
Message-ID: <227957.c1547497858@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1547497858
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update of `tensorboard` makes it possible to build `python311.tensorflow`, however, this build fails...
With the current version of `tensorboard` we get:
```
❮ nix-build -A python311Packages.tensorflow
error: tensorboard-2.11.0 not supported for interpreter python3.11
```
