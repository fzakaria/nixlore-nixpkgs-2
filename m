From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd-networkd-wait-online` with `networking.useNetworkd` broken as of systemd 253.6
Date: Mon, 07 Aug 2023 12:01:10 +0000
Message-ID: <247608.c1667725477@nixpkgs.nixlore.dev>
In-Reply-To: <247608@nixpkgs.nixlore.dev>
References: <247608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247608#issuecomment-1667725477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. It's broken and we also disables this in srvos everywhere: https://github.com/numtide/srvos/blob/85fed23fce8ada8017486090569c0a9054875d5c/nixos/common/networking.nix#L17
