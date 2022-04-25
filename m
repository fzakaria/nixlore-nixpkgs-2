From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/networkd: reimplement useDHCP in a sensible way
Date: Mon, 25 Apr 2022 16:49:56 +0000
Message-ID: <167327.c1108808785@nixpkgs.nixlore.dev>
In-Reply-To: <167327@nixpkgs.nixlore.dev>
References: <167327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167327#issuecomment-1108808785
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd say that useDHCP should indeed default to true, but we should also generate per-interface config and comment that.

Would be OK with that. Also, my concerns only apply to the use of scripted networking, how `nixos-generate-config` should behave with `networkd` being the default can be discussed when it's time :)
