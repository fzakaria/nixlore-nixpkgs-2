From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add sof (modern laptop sound) support for PulseAudio & GNOME
Date: Tue, 22 Sep 2020 13:58:43 +0000
Message-ID: <98470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Some recent Dell and Lenovo laptops use SOF for audio, which requires UCM support in PulseAudio:

* https://mail.gnome.org/archives/distributor-list/2020-September/msg00001.html
* https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/merge_requests/10#note_915865

NixOS [supports](https://github.com/NixOS/nixpkgs/commit/6fc9fd53dba25f61a6493e7c0d8fef5eca9c51bf) sof since kernel 5.5 (backported to NixOS 20.03) so we need to apply the patches above if we want sound on modern laptops to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98470
