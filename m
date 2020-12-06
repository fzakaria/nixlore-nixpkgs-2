From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamcmd/steam: 404 when fetching zenity.deb, zenity-common.deb
Date: Sun, 06 Dec 2020 22:11:06 +0000
Message-ID: <106105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106105
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ nix-shell -p steamcmd
[...]
curl: (22) The requested URL returned error: 404
error: cannot download zenity-common.deb from any mirror
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download zenity.deb from any mirror
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download zenity.deb from any mirror
builder for '/nix/store/1sv23gskpniflk8g5nz9aryhsz68vqll-zenity.deb.drv' failed with exit code 1
builder for '/nix/store/s20g7dpx52ylfpqv84h4ilnpp2qflnkf-zenity.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/g4g8fwp90z5jlq2na5ikyibg7apmdvzz-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zzzdfwiw7lmif1i10h1iv09sqsckrmyk-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0467irkbbyca9sral27in5fhmcyg7ldn-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6gjvp4iq06hk3fchnds8w4kgd3fcqas-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4d6h13m4lv73vgwp45hi86lbbscf7m8n-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5i20a0vci17alqi73m8qxc6n010kc8gd-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wk2m0im0hgrndflwgplbh2623cxlh3z9-steam-run-usr-multi.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/afk310kg9sx3x6265kzwl3pb36ipv6za-steam-run-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vbqlgr94pl17dzsl4j6mjvc860lqfmig-steam-run-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6hrncdgh18c80y2vj7f52g060v98li9q-steam-run-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xm3g4i69rwbrhsg0jpvnypkyz5b5kmdn-steam-run.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/g6a6x56zghcg68wvyg2di7j9gdy20xl3-steamcmd-20180104.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g6a6x56zghcg68wvyg2di7j9gdy20xl3-steamcmd-20180104.drv' failed
```

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.78, NixOS, 20.09.2004.81cda3ed881 (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(tmplt): `"nixos-20.09.2155.99f8282a658, unstable-21.03pre256757.cf7475d2061"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106105
