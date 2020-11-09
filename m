From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libreoffice: Use --without-system-libnumbertext instead of --disable-libnumbertext
Date: Mon, 09 Nov 2020 07:32:15 +0000
Message-ID: <103185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103185
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option to disable libnumbertext was removed with
https://git.libreoffice.org/core/commit/c392ecfa734731194c366e869a3c2475c53dc867
It will affect 7.1.

@ofborg build libreoffice-still

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103185
base-commit: b6bba58aef753592a58866d05b247209489971c3
