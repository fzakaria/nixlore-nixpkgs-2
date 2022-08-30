From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rust-cbindgen: package is not reproducibile
Date: Tue, 30 Aug 2022 15:56:59 +0000
Message-ID: <188988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188988
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building this package twice does not produce the same bit-by-bit result each time.

### Steps To Reproduce

`nix-build --check --keep-failed '<nixpkgs>' -A rust-cbindgen`

### Additional context

Doesn't always fail, but one diffoscope report is at https://r13y.com/diff/136623bbe6f21a95f668b55b03ceaafba56f692f6ce1533a8f0d3b025cb8417b-0f47a4ba1d3798bb7034b913cc392a52070ac0d89a728f27e447cf688ce438c2.html

### Notify maintainers

@mweinelt

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0, NixOS, 22.11 (Raccoon), 22.11.git.6512b21eabb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos-20.03pre194293.2436c27541b"`
 - nixpkgs: `/home/aengelen/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188988
