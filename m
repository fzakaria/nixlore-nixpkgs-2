From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable Nvidia GBM patches for Sway
Date: Tue, 19 Oct 2021 16:29:08 +0000
Message-ID: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nvidia proprietary driver 495+ supports GBM and Sway can work just fine: https://forums.developer.nvidia.com/t/nvidia-495-on-sway-tutorial-questions-arch-based-distros/192212

Though Sway developers reject to support the proprietary driver: https://github.com/swaywm/sway/issues/6342#issuecomment-867450822

So, all the relevant patches should be adopted by individual distros.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142234
