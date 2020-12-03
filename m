From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 12:58:14 +0000
Message-ID: <105709.c737957073@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#issuecomment-737957073
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wanted to try on https://github.com/antmicro/symbiflow-examples so I first tried the "official way" as described in the README (with Conda on regular distributions (tried Ubuntu 20.04 and CentOS 8)) and the examples are broken somehow…
> @CajuM did you try some synthesis with your Nix packages?

Yes, I did, only simple examples, though. But there's one package missing, symbiflow-arch-defs. I didn't add it because unarchived it's about ~20GiB, archived it's about 900MiB. And I'm not quite sure how to package it. The variant I use myself is to install only the files necessary for a given list of architectures. I uploaded it here if you need it in the meanwhile: https://gist.github.com/CajuM/1e435dfe783c5e136096260e152db930
