From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta: wifi interface showing up as eth0 since a recent nixos-unstable update
Date: Tue, 27 Jul 2021 21:56:06 +0000
Message-ID: <110898.c887860521@nixpkgs.nixlore.dev>
In-Reply-To: <110898@nixpkgs.nixlore.dev>
References: <110898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110898#issuecomment-887860521
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ $(nix-build -E 'with (import <nixpkgs>{}); inxi.override { withRecommends = true; }')/bin/inxi -Nxx
Network:   Message: No Device data found.
```
[dmesg.log](https://github.com/NixOS/nixpkgs/files/6888952/dmesg.log)
