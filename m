From: "Birdthatcantfly" <Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tribler crashes
Date: Wed, 05 Oct 2022 16:03:13 +0000
Message-ID: <194601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194601
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tribler crashes.

Error log:
`
Traceback (most recent call last):
  File "/nix/store/nb3bhv4q7l4bh1b1j114slycs9z0x9yx-tribler-7.11.0/src/tribler-gui/tribler_gui/widgets/tablecontentdelegate.py", line 248, in paint
    if not self.paint_exact(painter, option, index):
  File "/nix/store/nb3bhv4q7l4bh1b1j114slycs9z0x9yx-tribler-7.11.0/src/tribler-gui/tribler_gui/widgets/tablecontentdelegate.py", line 256, in paint_exact
    return drawing_action(painter, option, index, data_item)
  File "/nix/store/nb3bhv4q7l4bh1b1j114slycs9z0x9yx-tribler-7.11.0/src/tribler-gui/tribler_gui/widgets/tablecontentdelegate.py", line 338, in draw_subscribed_control
    self.subscribe_control.paint(
  File "/nix/store/nb3bhv4q7l4bh1b1j114slycs9z0x9yx-tribler-7.11.0/src/tribler-gui/tribler_gui/widgets/tablecontentdelegate.py", line 675, in paint
    font.setPixelSize(1.5 * self._thumb_radius)
TypeError: setPixelSize(self, int): argument 1 has unexpected type 'float'
`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Tribler
2. See error message.

### Notify maintainers
@xvapx @viric 

### Metadata
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.60-xanmod1, NixOS, 22.11 (Raccoon), 22.11pre414197.fd54651f5ff`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-22.05.tar.gz, nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194601
