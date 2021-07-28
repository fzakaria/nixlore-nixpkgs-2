From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta: wifi interface showing up as eth0 since a recent nixos-unstable update
Date: Wed, 28 Jul 2021 15:01:16 +0000
Message-ID: <110898.c888383074@nixpkgs.nixlore.dev>
In-Reply-To: <110898@nixpkgs.nixlore.dev>
References: <110898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110898#issuecomment-888383074
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`networking.wireless.iwd.enable` is true and iwd disables predictable interface naming scheme, see `/etc/systemd/network/80-iwd.link`
