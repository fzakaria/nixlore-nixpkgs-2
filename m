From: "jennydaman" <jennydaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman: fail to build images for other platforms
Date: Wed, 06 May 2026 22:30:04 +0000
Message-ID: <222830.c4392668347@nixpkgs.nixlore.dev>
In-Reply-To: <222830@nixpkgs.nixlore.dev>
References: <222830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222830#issuecomment-4392668347
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/334859 supposedly got this working with `docker`.

On 2025-02-22 "cross-architcture containers using binfmt/qemu" has been added to wiki.nixos.org: https://wiki.nixos.org/wiki/Podman#Cross-architecture_containers_using_binfmt/qemu

Today on 2026-05-06, I tried the instructions and they work (note that reboot is required, even if you do `nixos-rebuild switch`).
