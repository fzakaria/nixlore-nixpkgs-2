From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/syncthing: add 22000/udp to firewall
Date: Tue, 18 Jan 2022 09:43:42 +0000
Message-ID: <155443.c1015236425@nixpkgs.nixlore.dev>
In-Reply-To: <155443@nixpkgs.nixlore.dev>
References: <155443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155443#issuecomment-1015236425
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is the QUIC listener enabled by default? if so LGTM, if not it might be nice to open that port only if it's actually enabled (if that's easy to figure out from the module config at all)
