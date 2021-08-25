From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsCross.avr.buildPackages.gcc: workaround log limit on hydra
Date: Wed, 25 Aug 2021 19:48:32 +0000
Message-ID: <135692.c905824960@nixpkgs.nixlore.dev>
In-Reply-To: <135692@nixpkgs.nixlore.dev>
References: <135692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135692#issuecomment-905824960
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previously failing step's log sounds small enough now:
```bash
nix log /nix/store/22d4j9q5dxl1as20agq5sip9vswjyazx-avr-stage-static-gcc-debug-10.3.0.drv | wc -c
987291
```
