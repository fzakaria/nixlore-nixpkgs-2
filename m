From: "dthorpe" <dthorpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package install command given by nixos.org doesn't work.
Date: Fri, 14 Aug 2020 16:52:24 +0000
Message-ID: <95435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95435
X-GitHub-Login: dthorpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

search for a package on https://nixos.org.  say, "webstorm"
The search result page indicates:

> Install command | nix-env -iA nixos.jetbrains.webstorm

Copying that install command to my nix-enabled shell fails with error 
> error: attribute 'nixos' in selection path 'nixos.jetbrains.webstorm' not found

I understand from other bug/error discussion threads that this can be resolved by changing the package name to `nixpkgs.jetbrains.webstorm` but why is package search handing out broken names/commands?  Terrible experience for new users trying to get started with nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95435
