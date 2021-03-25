From: "nesnera" <nesnera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kodi plugin inputstream-adaptive - cannot be found by Search
Date: Thu, 25 Mar 2021 10:42:32 +0000
Message-ID: <117576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117576
X-GitHub-Login: nesnera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Inputstream-adaptive cannot be found using Add-ons > Add-ons browser > Search
\+ I believe it [should be displayed](https://www.kodi-guide.com/how-to-enable-inputstream-adaptive-in-kodi/) below Add-ons > Add-ons browser > Install from repository > Kodi Addon Repository > VideoPlayer InputStream. Currently I can only find it under the Add-ons > Add-ons browser > My add-ons > VideoPlayer InputStream

**To Reproduce**
Steps to reproduce the behavior:
1. Install plugin by `nixpkgs.config.kodi.enableInputStreamAdaptive = true;`
2. Restart Kodi and try to find the string "Input" among add-ons.

**Expected behavior**
The add-on will be found
\+ will be displayed under the community repository 

**Additional context**
The same goes for the `nixpkgs.config.kodi.enablePVRIPTVSimple = true;`
log file:
```
..
2021-03-25 10:07:41.921 T:139863748228032  NOTICE: ADDON: inputstream.adaptive v2.3.12 installed
..
2021-03-25 10:07:41.922 T:139863748228032  NOTICE: ADDON: pvr.iptvsimple v3.5.7 installed
..
```

**Notify maintainers**
@sephalon 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.96, NixOS, 20.09.3072.d4c29df154d (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(ln): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117576
