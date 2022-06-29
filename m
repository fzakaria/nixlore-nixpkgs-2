From: "elikoga" <elikoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-nspawn` as OCI backend
Date: Wed, 29 Jun 2022 09:08:48 +0000
Message-ID: <177602.c1169725579@nixpkgs.nixlore.dev>
In-Reply-To: <177602@nixpkgs.nixlore.dev>
References: <177602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177602#issuecomment-1169725579
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, should this hook into https://github.com/NixOS/nixpkgs/blob/nixos-22.05/nixos/modules/system/boot/systemd/nspawn.nix ? Or use it's own service to run the `systemd-nspawn` command

One thing to consider too is where to store the container images. I'd like to do that in the nix store but then we'd need to store the garbage collection roots somewhere
