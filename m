From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to overwrite /lib/firmware/ath11k/WCN6855/hw2.0/board-2.bin with a custom file / update ath11k
Date: Fri, 16 Dec 2022 11:07:14 +0000
Message-ID: <206381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206381
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey so the linux-firmware derivation already has that file existing but this specific firmware file doesn't work with the wifi card of the razer balde 14 2022, however there is a patched version here that does work : https://github.com/kvalo/ath11k-firmware

so i know we can use hardware.firmware to add files that don't already exist.
but is there a way to overwrite or patch existing files in /lib/firmware ?
thanks ! :)

i've been able to build a custom iso, but i hadn't got the time to time to test if it actually work yet as i haven't been at home for a few days.

i did run it with qemu and i can see that both version of the files exist in the nix store so idk which one linux will actually load.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206381
