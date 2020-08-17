From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builder for fontconfig-conf fails on unstable
Date: Mon, 17 Aug 2020 11:50:39 +0000
Message-ID: <95685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95685
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When rebuilding my NixOS unstable system I am getting the following failure:

```
[...]
rm: cannot remove '/nix/store/pqxvjd0gmx9y8q91r4vr72m03l4gwx19-fontconfig-conf/etc/fonts/2.11/conf.d/50-user.conf': No such file or directory
builder for '/nix/store/ph3kzyfmyg7jzqfjxfqkblwqmy8dgvj5-fontconfig-conf.drv' failed with exit code 1
cannot build derivation '/nix/store/x8hqsd8hssd2nsbwywgv7pnbsc94832y-fontconfig-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s82vqjm59l8vwflly5i4isj7xd00y654-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zfxa5z84pyglzfkzq0g0i04z0n84gsww-nixos-system-romildo-20.09pre238896.16fc531784a.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zfxa5z84pyglzfkzq0g0i04z0n84gsww-nixos-system-romildo-20.09pre238896.16fc531784a.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.14, NixOS, 20.09.git.6ecf3768a5e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre238896.16fc531784a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95685
