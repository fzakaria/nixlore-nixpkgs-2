From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 19:28:35 +0000
Message-ID: <146969.c991758497@nixpkgs.nixlore.dev>
In-Reply-To: <146969@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#issuecomment-991758497
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to add `apparmor-parser` to the Podman wrapper instead to make it more useful in non-NixOS contexts.
Also it's surprising behaviour that the _podman_ module would be the one adding `apparmor-parser` to the global `$PATH`, if anything that would belong in the _apparmor_ module.
