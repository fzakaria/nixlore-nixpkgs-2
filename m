From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.elementary-files: 6.0.4 -> 6.1.0
Date: Tue, 30 Nov 2021 01:18:57 +0000
Message-ID: <147963.c982190657@nixpkgs.nixlore.dev>
In-Reply-To: <147963@nixpkgs.nixlore.dev>
References: <147963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147963#issuecomment-982190657
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following content is machine generated and may contain invalid information.

---

#### pantheon.elementary-files: 6.0.4 -> 6.1.0
- [Release on GitHub](https://github.com/elementary/files/releases/tag/6.1.0)
- [Compare changes on GitHub](https://github.com/elementary/files/compare/6.0.4...6.1.0)

###### Comment

LGTM so far for the checked item, but I guess I cannot properly review this (again). I updated the `filechooser-portal-hardcode-gsettings-for-nixos.patch` again in 94d1b0d54154614c17be5e4c9465f05b45cf851d but I wonder if we still need this, so I added 0a989ec7caa63aabd47b4aff5aecd5a754cd6cea to drop the patch...😂

Filechooser for elementary-code (which forces use portals currently) still works. Send by email plugin successfully launches elementary-mail.

https://user-images.githubusercontent.com/20080233/143972790-abd78f67-7105-4b16-8d15-529d49834cad.png

###### To inspect upstream changes
- [x] [`Re-Adding "Send by Email" (#1822)`](https://github.com/elementary/files/commit/a3779bd303e2d7b39bdf224ae280d0a3e70d580e)
- [x] [`Add next release appdata for Send Mail portal; bump to v6.1 (#1883)`](https://github.com/elementary/files/commit/7ac08649629dab7790003eaa17854d344f01aee8)
- [x] [`Focus more results (#1882)`](https://github.com/elementary/files/commit/b38b40ac8b205fa3591f23915ae7818ea20d6f3e)
- [x] [`Fix empty trash context menu item when already empty (#1742)`](https://github.com/elementary/files/commit/6b9893645ece934cb8519cdb92992bab48bbe381)
- [x] [`filechooser-portal: Check for flatpak-builder before providing a build target (#1895)`](https://github.com/elementary/files/commit/6d0a77d3f07143997af4c171abc494b7a54219bd)
- [x] [`Do not lose pathbar entry text if another window is focused (#1847)`](https://github.com/elementary/files/commit/9382bcdfb74d065c16f97160c3497fb2ec2c8ef8)
- [x] [`Allow blank password attempt when connecting with a user name (#1832)`](https://github.com/elementary/files/commit/830e78ae3584b2cbb84ab55cb80c42826302db46)
- [x] [`Allow inserting bookmark after Recent (#1848)`](https://github.com/elementary/files/commit/e71ec1b44f00cd4a46af4d76afe844243c6264e3)
- [x] [`Use the elementary platforma and sdk for portal tester (#1900)`](https://github.com/elementary/files/commit/0a46c63d7dcc2c1e65d7cad2e3d65d018b77d419)
- [x] [`Inactivate browser button if dragged. (#1902)`](https://github.com/elementary/files/commit/498ad9a867642d640b570f4af84938710c8455d2)
- [x] [`filechooser-portal: Rewrite Dialog over Gtk.FileChooserWidget (#1899)`](https://github.com/elementary/files/commit/bd9d39a7ac78d0250b0432d76f9b7ec159494f6d)
- [x] [`FileChooserDialog: use Gtk.CheckButton.with_label (#1912)`](https://github.com/elementary/files/commit/52e2c231570650948c39489d9e226cabd6bb20cb)
- [x] [`Update next release appdata after filechooser update (#1913)`](https://github.com/elementary/files/commit/dcb48ab540292ffcca7dc90031e648cf3b0e4192)
- [x] [`Added revealer to remember checkbutton in connect server dialog (#1911)`](https://github.com/elementary/files/commit/d05fb818555ab4f28cb1952029909c476e7f1920)
- [x] [`Fix multiselect with rubberband (#1907)`](https://github.com/elementary/files/commit/17fd16ac74c91653f4f43942781e2b72b7dfd324)
- [x] [`Release 6.1.0 (#1897)`](https://github.com/elementary/files/commit/328a5a30206714c607bced6d655e2ea7cda9241d)
