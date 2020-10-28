From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Murmur can't read generated acme keys in 20.09
Date: Wed, 28 Oct 2020 22:36:14 +0000
Message-ID: <101980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101980
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
* The acme module lost the abitlity to set a generated certs/keys uid, only sets gid since https://github.com/NixOS/nixpkgs/pull/91121#pullrequestreview-510714303
* The murmur module only runs with `nogroup`

**Expected behavior**
The modules should fit together, preferably by the murmur module setting a proper gid.

**Notify maintainers**

@petabyteboy
@infinisil

@NixOS/acme

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.3113.d74573d8ae6 (Markhor)`
 - multi-user?: `yes`
^[[B^[[B^[[B - sandbox: `yes`
 - version: `nix-env (Nix) 3.0pre20200829_f156513`
 - channels(root): `"nixos-20.09.1469.13d0c311e3a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: [ services.murmur, security.acme ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101980
