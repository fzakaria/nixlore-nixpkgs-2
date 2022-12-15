From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-12-09
Date: Thu, 15 Dec 2022 13:56:54 +0000
Message-ID: <205270.c1353129934@nixpkgs.nixlore.dev>
In-Reply-To: <205270@nixpkgs.nixlore.dev>
References: <205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205270#issuecomment-1353129934
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still unresolved mass regressions:
- [x] `python3Packages.respx`  https://hydra.nixos.org/build/202039695
  I think this causes many hundred failures but mostly home-assistant.
  Maintainer: @fabaff.
- [x] `libjxl` on x86_64-darwin
  https://github.com/NixOS/nixpkgs/pull/204030#issuecomment-1352768690
  Skipped the checks for now.
