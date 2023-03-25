From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.88.1 -> 8.0.1
Date: Sat, 25 Mar 2023 09:32:10 +0000
Message-ID: <222172.c1483777970@nixpkgs.nixlore.dev>
In-Reply-To: <222172@nixpkgs.nixlore.dev>
References: <222172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222172#issuecomment-1483777970
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a birthday present, various version-detection got broken by the major bump.  (no surprise, really)

@fabaff (maintainer): `cameradar` vendors a dependency that breaks on this: https://hydra.nixos.org/log/3k7vm7bjh2g47b4bnyl1xlirb035f4zc-cameradar-5.0.2.drv
