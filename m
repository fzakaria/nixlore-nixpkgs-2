From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot not installing on unstable
Date: Wed, 02 Feb 2022 18:08:33 +0000
Message-ID: <156121.c1028214424@nixpkgs.nixlore.dev>
In-Reply-To: <156121@nixpkgs.nixlore.dev>
References: <156121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156121#issuecomment-1028214424
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first thought is to do `bootctl install` instead of `bootctl update` when "needs_install" is true;

https://github.com/NixOS/nixpkgs/blob/ee4d3df08b1c79e7608064741a6e07ebc1b6f197/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L256-L260
