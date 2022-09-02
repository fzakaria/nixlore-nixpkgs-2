From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wireguard: add option to set firewall mark and mtu
Date: Fri, 02 Sep 2022 16:55:41 +0000
Message-ID: <189176.c1235720114@nixpkgs.nixlore.dev>
In-Reply-To: <189176@nixpkgs.nixlore.dev>
References: <189176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189176#issuecomment-1235720114
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read the manual again and decided that it is not more fitting for `networking.wireguard.interfaces.<name>.mtu` to be of type `types.ints.positive` than `types.int` so I left it at the latter. Some Typos were fixed.
