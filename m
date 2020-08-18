From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blink causes error with nix-env --upgrade
Date: Tue, 18 Aug 2020 18:27:11 +0000
Message-ID: <95764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95764
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When invoking `nix-env --upgrade`, the following error is returned:

```sh
error: attribute 'buildPythonApplication' missing, at /nix/store/sv53rj4myzi332zq9g78gw700cf479vr-nixpkgs-20.09pre239139.a19e16756b6/nixpkgs/pkgs/applications/networking/instant-messengers/blink/default.nix:4:18
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env --upgrade`

**Expected behavior**
No error occurs, and `nix-env --upgrade` does not error.

**Additional context**
I have not directly installed blink.

**Notify maintainers**
@pSub 

**Metadata**
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0-10-amd64, Debian GNU/Linux, 10 (buster)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(stephenwithph): `"nixpkgs-20.09pre239139.a19e16756b6"`
 - nixpkgs: `/home/stephenwithph/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95764
