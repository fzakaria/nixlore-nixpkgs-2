From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us does not accept dead keys
Date: Wed, 06 Oct 2021 17:46:18 +0000
Message-ID: <140786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140786
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The Zoom application does not accept dead keys when inputting text on NixOS unstable system. X11 is configured with the xkb model _abnt2_, and layout _br_.

Dead keys are used to insert accented letters, for example. It is not working with Zoom, which is just ignoring the dead key.

For instance, if I type `'` followed by `a`, I should get an `á`. Zoom is giving me just `a`, without the acute accent.

### Notify maintainers
@danbst @tadfisher @doronbehar 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.9, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre320706.01f2f2842aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: zoom-us
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140786
