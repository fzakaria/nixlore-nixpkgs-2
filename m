From: "swthorn" <swthorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qFlipper crashes when choosing the "install from file" option.
Date: Mon, 07 Aug 2023 12:36:25 +0000
Message-ID: <247724.c1667777723@nixpkgs.nixlore.dev>
In-Reply-To: <247724@nixpkgs.nixlore.dev>
References: <247724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247724#issuecomment-1667777723
X-GitHub-Login: swthorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to close this, the solution was not to run qFlipper as sudo and instead correctly install the udev rules for the flipper zero. Nix does this by using:
```hardware.flipperzero.enable = true;```
