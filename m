From: "otopetrik" <otopetrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-image: allow building UEFI images
Date: Thu, 27 Oct 2022 12:49:43 +0000
Message-ID: <182759.c1293478735@nixpkgs.nixlore.dev>
In-Reply-To: <182759@nixpkgs.nixlore.dev>
References: <182759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182759#issuecomment-1293478735
X-GitHub-Login: otopetrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review.
Option renamed to `partitionTableType`, release notes updated.

Example [repository](https://github.com/otopetrik/proxmox-nixos-image-build-check) updated to use cloud-init and terraform to check that resulting images are working.
