From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamtinkerlaunch: doesn't do anything
Date: Tue, 10 Jan 2023 10:50:09 +0000
Message-ID: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Steam Tinker Launch doesn't do anything. A game started with it just closes again without ever showing any sign of life.

I tried Planetside 2 and TrackMania Nations Forever.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `ln -sfn /run/current-system/sw/bin/steamtinkerlaunch /Volumes/Games/Steam/compatibilitytools.d/SteamTinkerLaunch/steamtinkerlaunch` (because regular install installs the unwrapped version which obviously doesn't work, see https://github.com/NixOS/nixpkgs/issues/295902)
2. Select Steam Tinker Launch as compat tool for Steam game
3. Run Steam game

### Expected behavior
A clear and concise description of what you expected to happen.

I should at least see the GUI.

### Additional context
Add any other context about the problem here.

[steamtinkerlaunch.log](https://github.com/NixOS/nixpkgs/files/10381782/steamtinkerlaunch.log)

### Notify maintainers

@urandom2

### Metadata

a518c77148585023ff56022f09c4b2c418a51ef5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210018
