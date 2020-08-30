From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi-pdfreader 2.01
Date: Sun, 30 Aug 2020 02:23:04 +0000
Message-ID: <96647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96647
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to me that pdfreader 1.02 in nixos doesn't work with nixos 20.03 kodi version. It apears as disabled and I can't enable it.

When I install version 2.01 over zip file, it's visible but when I try to start it it crashes because no PIL support in python.

When I then add:
python37Packages.pillow   to my systempackages, it doesn't change anything. I can't also "from PIL import Image" the paths are probably not correctly set.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96647
