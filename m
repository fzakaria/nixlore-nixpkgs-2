From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remmina client to GNOME remote desktop server (RDP) results in black screen
Date: Tue, 20 Jun 2023 19:01:46 +0000
Message-ID: <238800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238800
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Like the title says.

This worked fine in NixOS 22.11, now broken in 23.05.

### Additional context
I have the server connected to a physical display and observe that mouse and keyboard events get forwarded to the remote side through Remmina, but the Remmina window is black. Both computers on same LAN.

...uhm, while I'm writing this, it seems that the display eventually appears in the Remmina client... if I wait a minute? But the image is seemingly frozen and if I make a change (looking at the physical display) the Remmina window doesn't update until another ~minute has passed. (So it's a remote desktop with 0.016 FPS!)

### Notify maintainers

For Remmina: @melsigl @ryantm 
For GNOME: @NixOS/gnome 

### Metadata
NixOS 23.05 (regression since 22.11).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238800
