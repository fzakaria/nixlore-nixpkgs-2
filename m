From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_gnome.cheese:_43.alpha_=E2=86=92_43.0?=
Date: Tue, 20 Dec 2022 10:02:35 +0000
Message-ID: <206986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206986
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

https://gitlab.gnome.org/GNOME/cheese/-/compare/43.alpha...43.0

~~Change log is still TODO~~ The only non-translation change is "Remove glibc debug environment variables".

Also patch clutter-gst with a mostly-patched-in-every-downstream [^1][^2][^3][^4] patch to resolve [an old cheese issue](https://gitlab.gnome.org/GNOME/cheese/-/issues/51).

[^1]: https://build.opensuse.org/package/view_file/openSUSE:Factory/clutter-gst/0001-video-sink-Remove-RGBx-BGRx-support.patch
[^2]: https://github.com/archlinux/svntogit-packages/blob/packages/clutter-gst/trunk/0001-video-sink-Remove-RGBx-BGRx-support.patch
[^3]: https://salsa.debian.org/gnome-team/clutter-gst/-/blob/debian/master/debian/patches/video-sink-Remove-RGBx-BGRx-support.patch
[^4]: https://src.fedoraproject.org/rpms/clutter-gst3/blob/rawhide/f/remove-rgbx-bgrx-support.patch

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/206986
base-commit: 6844c91781fdad8ad523b77ec9d1f35ff407a8e6
