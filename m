From: "ureciocais" <ureciocais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot coerce null to string (M1 Mac)
Date: Mon, 05 Sep 2022 16:08:52 +0000
Message-ID: <217856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217856
X-GitHub-Login: ureciocais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm getting `cannot coerce null to a string` from some Nix packages.
/nix/store/8br3hnwahahpi4m3s9xjd34xn18bf1l4-source/pkgs/stdenv/generic/make-derivation.nix:192:21
Here -> `name = "${attrs.pname}-${attrs.version}";`
Originated from:
```
       at /nix/store/8br3hnwahahpi4m3s9xjd34xn18bf1l4-source/pkgs/build-support/mkshell/default.nix:28:3:

           27| stdenv.mkDerivation ({
           28|   name = "nix-shell";
             |   ^
           29|   phases = ["nobuildPhase"];
```
Is it because it should be 

**Expected behavior**

No error

nix-env version is 2.11.0

**Additional context**

Add any other context about the problem here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217856
