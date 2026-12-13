From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calls
Date: Sun, 13 Dec 2026 18:51:54 +0000
Message-ID: <601968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601968
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix build .#calls

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/356885247

### Relevant log output

```console
ch64-linux> [485/505] Linking target plugins/provider/tests/provider
  calls-aarch64-linux> [486/505] Linking target plugins/provider/tests/origin
  calls-aarch64-linux> [487/505] Linking target plugins/provider/tests/call
  calls-aarch64-linux> [488/505] Linking target plugins/provider/tests/sip
  calls-aarch64-linux> [489/505] Linking target plugins/provider/tests/srtp
  calls-aarch64-linux> [490/505] Linking target plugins/provider/tests/media
  calls-aarch64-linux> [491/505] Linking target plugins/provider/tests/sdp-crypto
  calls-aarch64-linux> [492/505] Linking target tests/contacts
  calls-aarch64-linux> [493/505] Linking target tests/services/calls-dbus-server
  calls-aarch64-linux> [494/505] Linking target tests/dbus
  calls-aarch64-linux> [495/505] Linking target tests/emergency-call-types
  calls-aarch64-linux> [496/505] Linking target tests/manager
  calls-aarch64-linux> [497/505] Linking target tests/plugins
  calls-aarch64-linux> [498/505] Linking target tests/ringer
  calls-aarch64-linux> [499/505] Linking target tests/service-providers
  calls-aarch64-linux> [500/505] Linking target tests/settings
  calls-aarch64-linux> [501/505] Linking target tests/util
  calls-aarch64-linux> [502/505] Linking target tests/ui-call
  calls-aarch64-linux> [503/505] Linking target doc/libcalls-doc.so
  calls-aarch64-linux> [504/505] Linking target tests/application
  calls-aarch64-linux> [505/505] Generating doc/man-gnome-calls with a custom command (wrapped by meson to capture output)
  calls-aarch64-linux> buildPhase completed in 49 minutes 47 seconds
  calls-aarch64-linux> Running phase: checkPhase
  calls-aarch64-linux> bwrap: Creating new namespace failed, likely because the kernel does not support user namespaces.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261209.67376ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/i3nxwwk3l64smlbb2zwzh3bnx9lj0rl7-source`

### Notify maintainers

@craigem @bobby285271 @jtojnar @nekowinston @theCapypara @thunze

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/601968
