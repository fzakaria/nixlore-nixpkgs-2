From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nvidia driver doesn't compile
Date: Sun, 04 Jul 2021 17:23:32 +0000
Message-ID: <129233.c873629299@nixpkgs.nixlore.dev>
In-Reply-To: <129233@nixpkgs.nixlore.dev>
References: <129233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129233#issuecomment-873629299
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr for everyone facing this:
```nix
boot.kernelPackages = pkgs.linuxPackages_5_12;
```
should serve as a temporary workaround
