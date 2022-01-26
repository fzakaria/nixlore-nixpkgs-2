From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinc: Add `notify` option to make the systemd service of type "notify"
Date: Wed, 26 Jan 2022 10:02:32 +0000
Message-ID: <144118.c1022044610@nixpkgs.nixlore.dev>
In-Reply-To: <144118@nixpkgs.nixlore.dev>
References: <144118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144118#issuecomment-1022044610
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on supporting notify!

However, I think we shouldn't introduce an additional option for this if that's all it's going to do: you can set `systemd.services."tinc.yournet".serviceConfig` in your nixos config already. I _do_ think a more complete setup, which includes the script for notifying systemd, would be nice to have. Maybe even as a default!

As for configuring the netmask on the interface, that seems like something that should be done by networkd or similar?
