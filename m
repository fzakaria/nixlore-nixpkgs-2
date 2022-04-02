From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-desktop-portal: copy flatpak interfaces in and remove the libflatpak dep
Date: Sat, 02 Apr 2022 12:41:17 +0000
Message-ID: <166925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166925
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm watching a bunch of ostree/flatpak stuff build and noticed it was xdp pulling it in.

https://github.com/flatpak/xdg-desktop-portal/issues/296

https://github.com/flatpak/xdg-desktop-portal/blob/9e00c2f7ed922128c344914b8670abc67cf55608/configure.ac#L52=

It seems like we could copy the interfaces from flatpak to xdp and then not have to depend on libflatpak as a buildInput directly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166925
