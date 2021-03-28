From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After an upgrade from nixos-20.09 to nixos-unstable, `nixos-rebuild` segfaults
Date: Sun, 28 Mar 2021 20:01:01 +0000
Message-ID: <117835.c808951074@nixpkgs.nixlore.dev>
In-Reply-To: <117835@nixpkgs.nixlore.dev>
References: <117835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117835#issuecomment-808951074
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it was caused by the hardened profile. After removing, rebuld seems to work.
