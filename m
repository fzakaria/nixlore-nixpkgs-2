From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-30
Date: Sun, 03 Sep 2023 05:50:23 +0000
Message-ID: <252332.c1704014172@nixpkgs.nixlore.dev>
In-Reply-To: <252332@nixpkgs.nixlore.dev>
References: <252332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252332#issuecomment-1704014172
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the regressions due to rustc update #251174 (apparently) &ndash; they don't seem like anything to block for, but let me /cc the maintainers anyway:
- [x] `edge-runtime` @happysalada
  https://hydra.nixos.org/build/233594310/nixlog/2/tail
- [x] `eww*` @figsoda @legendofmiracles #253145 
  https://hydra.nixos.org/build/233537438/nixlog/3/tail
- [ ] `gitoxide` @syberant
  https://hydra.nixos.org/build/233481358/nixlog/3/tail
- [ ] `influxdb2` (libflux) @abbradar @danderson
  https://hydra.nixos.org/build/233405572/nixlog/3/tail
- [ ] `rome` @dit7ya @felschr
  https://hydra.nixos.org/build/233453580/nixlog/3/tail
- [ ] `srvc` @john-shaffer
  https://hydra.nixos.org/build/233561869/nixlog/3/tail
- [x] `turbo` @dlip
  https://hydra.nixos.org/build/233545788/nixlog/5/tail
- [x] `wasmtime` @ereslibre
  https://hydra.nixos.org/build/233586502/nixlog/2/tail
- [ ] `windmill` @dit7ya
  https://hydra.nixos.org/build/233468310/nixlog/119/tail
- [x] `aardvark-dns` / `podman` 8490868860c9
