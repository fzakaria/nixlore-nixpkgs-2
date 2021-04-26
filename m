From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pipewire: 0.3.25 -> 0.3.26
Date: Mon, 26 Apr 2021 15:15:16 +0000
Message-ID: <120748.c826921499@nixpkgs.nixlore.dev>
In-Reply-To: <120748@nixpkgs.nixlore.dev>
References: <120748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120748#issuecomment-826921499
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS, with something similar to

```
nix-build -A pipewire
systemctl --user stop pipewire.service pipewire.socket pipewire-media-session.service pipewire-pulse.service pipewire-pulse.socket
./result/bin/pipewire &
./result-mediaSession/bin/pipewire-media-session &
./result-pulse/bin/pipewire-pulse &
```
