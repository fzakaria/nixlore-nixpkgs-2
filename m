From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Performance regression in Gnome 41.1 on kernel >=5.16.10 with AMDGPU driven Navi 14 based cards
Date: Sat, 23 Apr 2022 13:41:25 +0000
Message-ID: <169949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169949
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Updating from kernel 5.16.9 to 5.16.10 and above (tested on 5.17.4) leads to performance degradation in Gnome 41.1 on AMDGPU driven Navi 14 based card in animations such as moving between workspaces, opening applications menu and moving of desktop windows.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Update Linux kernel from 5.16.9 to 5.16.10 or above
2. Run Gnome 41.1 with AMDGPU driver and AMD 5500XT Navi 14 based card on 4k@60Hz
3. Move larger windows around with mouse, open app menu or switch between workspaces
4. Enjoy sluggish animations!

### Expected behavior

Smooth animations on 4k@60hz as on kernel 5.16.9

### Additional context

I assume that the bug is due to some change in the Linux kernel from 5.16.9 to 5.16.10. Changelog for kernel 5.16.10 included several changes to AMDGPU drivers. Any help on how to go after the problem on my own are appreciated.

### Notify maintainers
@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169949
