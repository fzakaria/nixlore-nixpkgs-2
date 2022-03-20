From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/isso: systemd unit hardening
Date: Sun, 20 Mar 2022 08:55:22 +0000
Message-ID: <140840.c1073203010@nixpkgs.nixlore.dev>
In-Reply-To: <140840@nixpkgs.nixlore.dev>
References: <140840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140840#issuecomment-1073203010
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream does not provide a Systemd example, but links to https://salsa.debian.org/jelmer/isso/-/blob/master/debian/isso.service witch only define `NoNewPrivileges=yes` as a hardening option.
