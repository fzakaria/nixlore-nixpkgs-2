From: "kravemir" <kravemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: display progress bar
Date: Sat, 14 Jan 2023 09:31:06 +0000
Message-ID: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663
X-GitHub-Login: kravemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to if `nixos-rebuild` would show progress information, so one can estimate how much of build/download is completed and how much is outstanding.

The progress would be very beneficial for upgrading to a new release. Also, when setting up a new machine with lots of packages.

**Existing nix issue**

There is already an existing feature request at [nix/issues/1952](https://github.com/NixOS/nix/issues/1952), but the issue was closed with reason, that it belongs to nixpkgs:

- https://github.com/NixOS/nix/issues/1952#issuecomment-992515699

**Workaround**

The `nix` command already supports progress bar. This can be utilized to build nixos system, from [this comment](https://github.com/NixOS/nix/issues/1952#issuecomment-373928543):

> As a workaround, do `nix build --no-link -f '<nixpkgs/nixos>' config.system.build.toplevel` to actually build the system before running nixos-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210663
