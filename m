From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_5_4_hardened: don't build on x86_64-linux anymore
Date: Fri, 19 Aug 2022 08:43:33 +0000
Message-ID: <187409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187409
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.4 hasn't configured successfully on x86_64-linux for months.
People don't seem to care, but the 5.4 packages clutter failure lists
on Hydra + tools.
https://hydra.nixos.org/job/nixpkgs/trunk/linux_5_4_hardened.x86_64-linux/all

Perhaps surprisingly, it works on aarch64-linux and also on older kernels.

###### Things done
None of the usual list is applicable here, I believe.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/187409
base-commit: b055aadc3d69aa1183d4c88f904c6bda096c9ae5
