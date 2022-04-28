From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The NVIDIA driver was unable to open 'libnvidia-glvkspirv.so.510.60.02'. This library is required at run time.
Date: Thu, 28 Apr 2022 15:29:36 +0000
Message-ID: <170788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170788
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to launch elden ring on nvidia 3080 with the 510.60 drivers I get the following errors with a crash on launch: The NVIDIA driver was unable to open '[libnvidia-glvkspirv.so](http://libnvidia-glvkspirv.so/).510.60.02'.  This library is required at run time.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix.pkgs.config.allowUnfree = true;
2. services.xserver.videoDrivers = ["nvidia" ];
3. hardware.opengl.enable = true;
4. programs.steam.eanble = true;

### Expected behavior
The game should launch without crashing as it does on other distributions



### Notify maintainers

@colemickens (just added this here because you said cc you)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/170788
