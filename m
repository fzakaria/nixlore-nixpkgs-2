From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-keyring: Fix compatibility with libcap_ng >= 0.8.1
Date: Mon, 01 Feb 2021 12:10:57 +0000
Message-ID: <111557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111557
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ever since #109102 was merged, I am getting the following error in journalctl:
```
gnome-keyring-daemon: error dropping process capabilities, aborting
```
This was fixed upstream in https://gitlab.gnome.org/GNOME/gnome-keyring/-/merge_requests/34 but no gnome-keyring release contains the fix yet.

###### Things done

- Built on platform(s)
   - [x] NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111557
base-commit: bbc0f1cbb31ae4c60996063d0db8a9bd1f86e602
