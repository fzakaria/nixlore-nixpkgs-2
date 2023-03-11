From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Sat, 11 Mar 2023 16:17:56 +0000
Message-ID: <218143.c1464945162@nixpkgs.nixlore.dev>
In-Reply-To: <218143@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#issuecomment-1464945162
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NVM, related to steam-fhs

```
error: builder for '/nix/store/wdi5z3sx2fknvrh9b799j8yi790y6i13-tracker-3.5.0.rc.drv' failed with exit code 3
error: 1 dependencies of derivation '/nix/store/9zvas5ng2zq6270yk60dvg1x375phxhb-gtk+3-3.24.37.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bi588qd6z5wp7swkcp1lpdp5qfyg115p-steam-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1ndpzd2nyzb6pwcgwfagb7ppljgx02v-steam-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6w8ygdiqnm5nh1y7la4f8slmazgr6vkn-steam-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sykhy6r0fwzkr2x9s7j2jycygsl72lx9-steam-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l5kr3653gxh998l267qy6rpk059jqrpk-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xcdjjckfc2ba286bwp0k99v30mg5ymli-steam.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vf0frnx0ym9xqw9s5bwbixa6cs8f4fyv-steam-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7b60cfnqck3spjjz57x1hl7b85nc4wma-steam.drv' failed to build
error: 2 dependencies of derivation '/nix/store/ly50j4f12j65v4356gc4cb460qd3848l-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3av31fxpzd8a8rk8gbkgay4qxshcz79v-steam-run_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwqk2hj35g40a0w0dady5anjfzcwlp53-steam_fish-completions.drv' failed to build
error: 2 dependencies of derivation '/nix/store/472w93843vd6rx802bc6w6ab34jfzdax-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k2i17mmq34221shsx8yh257y2k6ni31g-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njhvvw9jl2c39qal7i2rlkmx9vzprn1b-etc-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dz5cv2djl8idx9x80kr5b9ny49f8i69-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3yi8lzldins5zsfa7g6d1r66wcgwd5rj-set-environment.drv' failed to build
error: 2 dependencies of derivation '/nix/store/k1hcvh8q1dhs6mbsa55n7n2qm6b947ns-system_fish-completions.drv' failed to buil
```

tracker builds fine otherwise; will file an issue mentioning steam maintainers
