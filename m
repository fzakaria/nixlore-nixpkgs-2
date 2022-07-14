From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake/setup-hook.sh: Don't skip build-RPATH
Date: Thu, 14 Jul 2022 06:56:33 +0000
Message-ID: <108496.c1184067990@nixpkgs.nixlore.dev>
In-Reply-To: <108496@nixpkgs.nixlore.dev>
References: <108496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1184067990
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skimming through `staging-next` hydra failures there still seem to be more of these:

- [x] edgetx: https://hydra.nixos.org/build/183627478
- [x] fltk14: https://hydra.nixos.org/build/183595917
- [x] libvisio2svg: https://hydra.nixos.org/build/183546265
- [x] mapserver: https://hydra.nixos.org/build/183721865
- [x] monosat: https://hydra.nixos.org/build/183556642
- [x] openhmd: https://hydra.nixos.org/build/183737176
- [x] opentx: https://hydra.nixos.org/build/183630860
- [x] resim: https://hydra.nixos.org/build/183564728
- [x] shadowsocks-libev: https://hydra.nixos.org/build/183503776
- [x] simgrid: https://hydra.nixos.org/build/183546679
- [x] sipp: https://hydra.nixos.org/build/183517097

A few mor will probably pop up when qt fixes will get grabbed by hydra.
