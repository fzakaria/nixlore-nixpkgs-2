From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-17
Date: Wed, 19 Jul 2023 18:02:43 +0000
Message-ID: <244111.c1642521889@nixpkgs.nixlore.dev>
In-Reply-To: <244111@nixpkgs.nixlore.dev>
References: <244111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244111#issuecomment-1642521889
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mass darwin regressions:
 - [x] numpy
   https://github.com/NixOS/nixpkgs/pull/244250
 - [x] `librsvg` on x86_64-darwin
   https://hydra.nixos.org/build/228260856/nixlog/3/tail
   https://github.com/NixOS/nixpkgs/pull/244471
   
 And linux:
 - [x] `virtualbox` fails on some xml docs processing?
   https://hydra.nixos.org/build/228189683/nixlog/1/tail
   3c10b650b91a
 - [x] `libreoffice` &ndash; all compiled variants fail with some boost-related linker error
   https://hydra.nixos.org/build/228218374/nixlog/1/tail
   https://github.com/NixOS/nixpkgs/pull/240604#issuecomment-1643601366
   #244498
