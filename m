From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] python3Packages.hydra: exclude failing Python versions
Date: Thu, 07 Apr 2022 08:28:08 +0000
Message-ID: <162234.c1091303254@nixpkgs.nixlore.dev>
In-Reply-To: <162234@nixpkgs.nixlore.dev>
References: <162234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162234#issuecomment-1091303254
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure about the aarch64 restriction?  I see it failing on x86 as well: https://hydra.nixos.org/job/nixos/release-21.11/nixpkgs.python38Packages.hydra.x86_64-linux
