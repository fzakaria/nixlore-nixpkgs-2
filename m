From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] red: init at 0bfb499
Date: Tue, 08 Sep 2020 18:11:09 +0000
Message-ID: <90035.c689048568@nixpkgs.nixlore.dev>
In-Reply-To: <90035@nixpkgs.nixlore.dev>
References: <90035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90035#issuecomment-689048568
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: build of '/nix/store/5s7ws1ryq62mcdma9x7dxz72pz4hy2m9-red-unstable-2019-04-04-go-modules.drv' on 'ssh://nix@morpheus.r' failed: hash mismatch in fixed-output derivation '/nix/store/hghvy88y8j1i00ldnwcp1k630jii1m5h-red-unstable-2019-04-04-go-modules':
  wanted: sha256:0640x6p5hi7yp001cw13z5a17bi9vgd3gij5fxa1y06d3848cv7l
  got:    sha256:0a107hiaid0fprbm8lzakkqz5xlvrwv43b3avz3cxmix59xy0d7i
builder for '/nix/store/5s7ws1ryq62mcdma9x7dxz72pz4hy2m9-red-unstable-2019-04-04-go-modules.drv' failed with exit code 1; last 10 log lines:
  go: downloading golang.org/x/sys v0.0.0-20190222072716-a9d3bda3a223
  go: downloading golang.org/x/text v0.3.0
  go: downloading github.com/mattn/go-runewidth v0.0.4
  go: downloading github.com/lucasb-eyer/go-colorful v0.0.0-20181028223441-12d3b2882a08
  go: downloading github.com/gdamore/encoding v1.0.0
  go: downloading github.com/rivo/uniseg v0.0.0-20190313204849-f699dde9c340
  installing
  hash mismatch in fixed-output derivation '/nix/store/hghvy88y8j1i00ldnwcp1k630jii1m5h-red-unstable-2019-04-04-go-modules':
    wanted: sha256:0640x6p5hi7yp001cw13z5a17bi9vgd3gij5fxa1y06d3848cv7l
    got:    sha256:0a107hiaid0fprbm8lzakkqz5xlvrwv43b3avz3cxmix59xy0d7i
cannot build derivation '/nix/store/ajl51kpjpfpb9mcdv8b7g69vr4cnc2b9-red-unstable-2019-04-04.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sial4pfnpwffnc8jkxxlg3x49sw7jpvc-env.drv': 1 dependencies couldn't be built
```
