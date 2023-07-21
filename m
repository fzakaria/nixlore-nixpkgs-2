From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.home-assistant: allow extending the DeviceAllow-list
Date: Fri, 21 Jul 2023 22:00:38 +0000
Message-ID: <244726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244726
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use a module (such as https://github.com/thecode/ha-rpi_gpio) which uses a device (such as `/dev/gpiochip0`), you somehow need a way to allow the home-assistent systemd service to access that device (by adding something like `/dev/gpiochip0 rw` to `DeviceAllow`).

Perhaps something to build on top of https://github.com/NixOS/nixpkgs/pull/160346

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244726
