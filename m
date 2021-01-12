From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amdgpu: add option for Display Core support
Date: Tue, 12 Jan 2021 10:13:35 +0000
Message-ID: <107400.c758553121@nixpkgs.nixlore.dev>
In-Reply-To: <107400@nixpkgs.nixlore.dev>
References: <107400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107400#issuecomment-758553121
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for setting them universally (in `pkgs/os-specific/linux/kernel/common-config.nix`). I misunderstood originally, thinking that these options will break some other GPUs, but if that's not the case we should enable them everywhere, so that all the affected users don't have to build their own kernel.
