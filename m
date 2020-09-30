From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: harden and improve service
Date: Wed, 30 Sep 2020 19:50:20 +0000
Message-ID: <99039.c701608149@nixpkgs.nixlore.dev>
In-Reply-To: <99039@nixpkgs.nixlore.dev>
References: <99039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99039#issuecomment-701608149
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's also important that this just goes for network-online.target and not network.target https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/
