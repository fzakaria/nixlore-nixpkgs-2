From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd-boot-builder: always do syncfs, even after a failure + cleanups
Date: Tue, 10 Oct 2023 08:27:33 +0000
Message-ID: <251637.c1754684275@nixpkgs.nixlore.dev>
In-Reply-To: <251637@nixpkgs.nixlore.dev>
References: <251637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251637#issuecomment-1754684275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All tests succeeds:

```
┣━━━ Builds
┗━ ∑︎ ⏵︎ 0 │ ✔︎ 106 │ ⏳︎ 0 │ Finished at 10:23:37 after 4m5s
/nix/store/9mfx2vlmj1ndfg37dw7956rhvfaqapi2-vm-test-run-systemd-boot
/nix/store/h484wbfbflkrhm7y3qv6z9hs8ivld912-vm-test-run-systemd-boot-entry-filename
/nix/store/02pndk0ifcxvlksv3s0ppv6x6c1dmgp8-vm-test-run-systemd-boot-extra-entries
/nix/store/0la76jgi90s99g5kdx7yikzk9cv9qg1x-vm-test-run-systemd-boot-extra-files
/nix/store/pdhh77h45d42pn93mwcp1l2yvy7najvd-vm-test-run-systemd-boot-fallback
/nix/store/pmvz5yzx9ycrwkz4f5jd2m9vvh5mbqh4-vm-test-run-systemd-boot-memtest86
/nix/store/gfk5kv996bab37x9vlpfc2yv7salz4kj-vm-test-run-systemd-boot-netbootxyz
/nix/store/y9480f73bhqnz2d5n8wlmddn28ws5f1z-vm-test-run-systemd-boot-specialisation
/nix/store/m0gbr8bik65319019l11xhj3l7gcdlg6-vm-test-run-systemd-boot-switch-test
/nix/store/73hqxd2ybcx6h3myba21ihibp0vwjx1k-vm-test-run-uefi-large-file-workaround
/nix/store/4kyizr3if2pdqiqfnh6gigsqjhdmm12q-vm-test-run-systemd-boot-update
nom-build nixos/tests/systemd-boot.nix --builders ''  37.71s user 8.18s system 18% cpu 4:05.50 total
```
