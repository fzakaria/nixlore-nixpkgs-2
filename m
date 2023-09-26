From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: 2.49 -> 2.50pre2023-01-12; 2.50pre20171114 -> remove
Date: Tue, 26 Sep 2023 13:49:09 +0000
Message-ID: <236927.c1735582082@nixpkgs.nixlore.dev>
In-Reply-To: <236927@nixpkgs.nixlore.dev>
References: <236927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236927#issuecomment-1735582082
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 236927` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- klipper-firmware
- klipper-flash

  24 packages built:

- advi
- apostrophe
- avrdude
- avrdudess
- blahtexml
- blahtexml.doc
- bluespec
- bluespec.doc
- clisp
- ne
- nuweb
- opentx
- qmk
- qmk.dist
- texlive.combined.scheme-full
- texlive.combined.scheme-medium
- tinygo
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec
- zettlr
- zettlr-beta

klipper-firmware is failing on hydra with the same error: https://hydra.nixos.org/eval/1799650?filter=klipper-firmware&compare=1799628&full=
