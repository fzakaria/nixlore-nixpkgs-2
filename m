From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon with amdgpu-pro driver: xorg fails to start
Date: Fri, 08 Apr 2022 18:20:31 +0000
Message-ID: <167909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167909
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.desktopManager.pantheon.enable = true;`
2. `services.xserver.videoDrivers = [ "amdgpu-pro" ];`
3. Fatal server error

Full Xorg log: https://gist.github.com/davidak/fc9fcbc2b23c0b67a678443b79f30ded

### Expected behavior
Same as with amdgpu driver.

### Screenshots

![signal-2022-04-08-205904](https://user-images.githubusercontent.com/91113/163630778-a970629e-018e-4b44-a9e5-e376d3c89ab7.jpeg)

### Additional context
It works perfectly with amdgpu driver.

### Notify maintainers

@corngood asked for log in https://github.com/NixOS/nixpkgs/pull/151019#issuecomment-1001810016.

Can you have a look?

### Metadata

Build from unstable: 22.05pre367572.b6966d911da

Still reproducible with 22.05pre369524.5181d5945ed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/167909
