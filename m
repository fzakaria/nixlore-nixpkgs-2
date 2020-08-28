From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2: use python3 by default
Date: Fri, 28 Aug 2020 14:16:01 +0000
Message-ID: <96450.c682600182@nixpkgs.nixlore.dev>
In-Reply-To: <96450@nixpkgs.nixlore.dev>
References: <96450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96450#issuecomment-682600182
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Tested `$ nix-build nixos/release-combined.nix -A nixos.tests.boot-stage1.x86_64-linux
` and `$ nix-build nixos/release-combined.nix -A nixos.tests.simple.x86_64-linux` and pushed 9369f74fb28fbf7e79ffe102e3a3dbdef3b2981e.
