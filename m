From: "nixdaemon" <nixdaemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openmw-tes3mp: 0.7.1 -> 0.7.0-alpha
Date: Sat, 08 Jan 2022 04:12:49 +0000
Message-ID: <153944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153944
X-GitHub-Login: nixdaemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the latest version of [openmw-tes3mp](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/games/openmw/tes3mp.nix) in nixpkgs does not match the release version people use to host TES3MP servers ( 0.7.0-alpha). as a result, when someone tries to connect, they are kicked because their client's version doesn't match the server version.

### Steps To Reproduce
steps to reproduce the behavior:
1. install openmw-tes3mp (this will require data files from the game The Elder Scrolls III: Morrowind)
2. connect to a server ( I have a server up that is hosted at https://bottom.rs )
3. watch yourself get kicked

### Expected behavior
the packaged version of TES3MP should connect to a server without an issue

### Additional Content
the 0.7.0-alpha builds are advertised by the TES3MP community and it's developers as stable builds, listed here: https://github.com/TES3MP/openmw-tes3mp/releases/tag/0.7.0-alpha and that 0.7.1 is a dev build that is not meant for general use, usually with breaking features and additions that are still being tested out.

this is my first time filing a bug in this repo and i am not sure if this is the right place

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153944
