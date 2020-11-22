From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: HDMI display stucks on `Starting Kernel ...` on Raspberry Pi 3 Model B V1.2
Date: Sun, 22 Nov 2020 14:51:28 +0000
Message-ID: <104609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104609
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
HDMI display stucks on `Starting Kernel ...`

**To Reproduce**
I have two Raspberry Pi 3 Model B V1.2 :
* the first, with a black case
* the second, with a white case

I have two micro SD card :
* the first, 4Go, i used since few months
* the second, 32Go, i just burned from this image https://hydra.nixos.org/build/130467108

| | Raspberry Pi 3 Model B V1.2 (black case) | Raspberry Pi 3 Model B V1.2 (white case) |
| :-- | :-- | :-- |
| micro SD 4Go | works well, did many generations together | HDMI display stucks on `Starting Kernel ...` but SystemD's services work (SSH, PulseAudio, SpotifyD ...) |
| micro SD 32Go | works well, display the initial prompt | HDMI display stucks on `Starting Kernel ...` |

**Expected behavior**
The HDMI display should not be stuck whichever which Raspberry Pi I use

**Screenshots**
![Raspberry_Pi_3_Model_B_V1 2_black_case](https://user-images.githubusercontent.com/6325757/99906454-8cfe5100-2cd7-11eb-9ec2-40ec99ab4675.jpg)
![Raspberry_Pi_3_Model_B_V1 2_white_case](https://user-images.githubusercontent.com/6325757/99906455-8e2f7e00-2cd7-11eb-9805-fb988d7c17af.jpg)

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
I don't know, it should be related to this : https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/sd-image-aarch64.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104609
