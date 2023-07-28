From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B+ does not boot with latest kernel from 21.11
Date: Fri, 28 Jul 2023 21:14:52 +0000
Message-ID: <162435.c1656341992@nixpkgs.nixlore.dev>
In-Reply-To: <162435@nixpkgs.nixlore.dev>
References: <162435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162435#issuecomment-1656341992
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue too.  I successfully fixed it by replacing my old firmware with the files from nixos-sd-image-23.05.2300.f3fbbc36b4e-aarch64-linux.img.zst, which comes from [hydra build 229325903](https://hydra.nixos.org/build/229325903).

Does anyone know what Nix expression I could use to build those same firmware files myself?  Or if you could just say what Nix expression is used to build the SD image I downloaded from Hydra, that would be helpful, because I can probably find the firmware in there.
