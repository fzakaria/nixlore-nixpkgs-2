From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 11:01:37 +0000
Message-ID: <98176.c726006836@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-726006836
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the error that you have, it seems to me that we should add `char-drm` to `DeviceAllow`.

How are you testing this exactly? Are you using a hand-placed service file? You can use `systemctl show ffmpeg.service` to check if your modifications are taken into account.
