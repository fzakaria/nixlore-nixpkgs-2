From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.lidarr utilises magic number
Date: Sun, 18 Jun 2023 23:11:02 +0000
Message-ID: <238487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238487
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `services.lidarr` option currently utilises a [magic number](https://github.com/NixOS/nixpkgs/blob/04af42f3b31dba0ef742d254456dc4c14eedac86/nixos/modules/services/misc/lidarr.nix#L72) - this could be added as an option to the service

### Steps To Reproduce
Read source code linked above

### Expected behavior
The service has a `port` option that can be utilised

### Notify maintainers
@etu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238487
