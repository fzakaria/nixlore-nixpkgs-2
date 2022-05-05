From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-destkop-wayland: Failed to load GLES library: libGLESv2.so.2
Date: Thu, 05 May 2022 14:15:59 +0000
Message-ID: <158947.c1118609377@nixpkgs.nixlore.dev>
In-Reply-To: <158947@nixpkgs.nixlore.dev>
References: <158947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158947#issuecomment-1118609377
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue trying to run `obsidian` [without  xwayland](https://forum.obsidian.md/t/meta-post-linux-tips-tricks-solutions-to-common-problems/6291/10):
```
% obsidian --enable-features=UseOzonePlatform --ozone-platform=wayland
2022-05-05 14:14:57 Loading updated app package /home/ryan/.config/obsidian/obsidian-0.14.6.asar
[3129454:0505/151458.112554:ERROR:object_proxy.cc(642)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[3129454:0505/151458.112642:ERROR:select_file_dialog_impl_portal.cc(243)] Failed to read portal version property
[3129454:0505/151458.130380:ERROR:cursor_loader.cc(114)] Failed to load a platform cursor of type kNull
zsh: segmentation fault (core dumped)  obsidian --enable-features=UseOzonePlatform --ozone-platform=wayland
[3129544:0100/000000.147346:ERROR:egl_util.cc(74)] Failed to load GLES library: libGLESv2.so.2: libGLESv2.so.2: cannot open shared object file: No such file or directory
```
