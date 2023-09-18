From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate `meta.outputsToInstall`
Date: Mon, 18 Sep 2023 14:51:02 +0000
Message-ID: <255909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255909
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`outputsToInstall` apparently is a hack around things going on in `nix-env` that may have spilled into Nixpkgs somewhen in the past. Currently it's only used in a very few place in Nixpkgs, some of which decidedly _remove_ the attribute from the derivation.

## References

https://nixos.org/manual/nixpkgs/unstable/#sec-multiple-outputs-installing-nix-env
https://nixos.org/manual/nix/unstable/command-ref/nix-env/install

### Expected behavior

That thing should not exist, as it would break reasonable assumptions about how `nix-env` may work but doesn't.

@infinisil this may be something for the Nixpkgs Architecture Team to decide.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255909
