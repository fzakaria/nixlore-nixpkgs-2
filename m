From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Wed, 14 Jul 2021 08:04:52 +0000
Message-ID: <129408.c879685265@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408#issuecomment-879685265
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this PR is needed for "encrypted secondary swap partition" situation. For the boot drive
`boot.initrd.luks.devices.<name>.allowDiscards` seems suffice as `root` and `swap` should be mounted during `initrd`.
