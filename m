From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add option for explicitly named network interfaces
Date: Thu, 23 Jun 2022 19:05:48 +0000
Message-ID: <178290.c1164768843@nixpkgs.nixlore.dev>
In-Reply-To: <178290@nixpkgs.nixlore.dev>
References: <178290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178290#issuecomment-1164768843
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I'm actually replacing `build-vms.nix` by modules in

 - https://github.com/NixOS/nixpkgs/pull/176557

The changes in `build-vms.nix` can be applied to the `testing/network.nix` file instead.

I'm arranging to run aforementioned PR on Hydra. I think this PR can be the next one to run there.
