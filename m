From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Fri, 02 Oct 2020 19:18:07 +0000
Message-ID: <99301.c702913148@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-702913148
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just did, no change in the paths. Is something wrong on my system? 

Here's the log:

```
[munksgaard@church:~]$ sudo nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/j163rb74k5qdjh5dr9gw1qzb25138an2-system-path.drv
  /nix/store/1jxnyzic8mf7nmsjhd6q3cf1rvvrzasf-dbus-1.drv
  /nix/store/03y2k8wpqqgmbdi4vxdrc16fdpx73zhl-unit-dbus.service.drv
  /nix/store/1ib2jrmhir20cxqmbjb08n8xklq16qki-user-units.drv
  /nix/store/in2gd2kdqg9armmfxnnpi52qmlcyjavr-unit-polkit.service.drv
  /nix/store/m83yx2kvpjnmyp7zm3h83d1m27jg8755-unit-systemd-fsck-.service.drv
  /nix/store/yhnd0iivxjay8bhc9hfypz30cjarr76z-unit-dbus.service.drv
  /nix/store/x6hvxw91s0xpaskvsx9a58hp51zl8w1s-system-units.drv
  /nix/store/lfacxj4x46ndvm6h3vf8nv7yb6hwafhb-etc.drv
  /nix/store/pvw67b5m3aq34p85v39a6143mc933wlz-initrd-linux-5.4.67.drv
  /nix/store/fyhhkx198bf1qyc68lzg28qmgv6akdsj-nixos-system-church-21.03pre244932.84d74ae9c9c.drv
building '/nix/store/j163rb74k5qdjh5dr9gw1qzb25138an2-system-path.drv'...
building '/nix/store/pvw67b5m3aq34p85v39a6143mc933wlz-initrd-linux-5.4.67.drv'...
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/appdata/redshift-gtk.appdata.xml' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/appdata/redshift-gtk.appdata.xml'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/man/man1/redshift.1.gz' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/man/man1/redshift.1.gz'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/applications/redshift-gtk.desktop' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/applications/redshift-gtk.desktop'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/applications/redshift.desktop' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/applications/redshift.desktop'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/icons/hicolor/scalable/apps/redshift-status-off.svg' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/icons/hicolor/scalable/apps/redshift-status-off.svg'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/icons/hicolor/scalable/apps/redshift.svg' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/icons/hicolor/scalable/apps/redshift.svg'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/share/icons/hicolor/scalable/apps/redshift-status-on.svg' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/share/icons/hicolor/scalable/apps/redshift-status-on.svg'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/statusicon.py' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/statusicon.py'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/utils.py' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/utils.py'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/utils.cpython-38.opt-1.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/utils.cpython-38.opt-1.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/__init__.cpython-38.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/__init__.cpython-38.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/controller.cpython-38.opt-1.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/controller.cpython-38.opt-1.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/utils.cpython-38.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/utils.cpython-38.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/controller.cpython-38.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/controller.cpython-38.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/defs.cpython-38.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/defs.cpython-38.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/__init__.cpython-38.opt-1.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/__init__.cpython-38.opt-1.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/defs.cpython-38.opt-1.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/defs.cpython-38.opt-1.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/statusicon.cpython-38.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/statusicon.cpython-38.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__pycache__/statusicon.cpython-38.opt-1.pyc' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__pycache__/statusicon.cpython-38.opt-1.pyc'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/__init__.py' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/__init__.py'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/defs.py' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/defs.py'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/lib/python3.8/site-packages/redshift_gtk/controller.py' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/lib/python3.8/site-packages/redshift_gtk/controller.py'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/bin/.redshift-gtk-wrapped' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/bin/.redshift-gtk-wrapped'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/bin/redshift-gtk' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/bin/redshift-gtk'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/bin/.redshift-wrapped' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/bin/.redshift-wrapped'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/bin/..redshift-gtk-wrapped-wrapped' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/bin/..redshift-gtk-wrapped-wrapped'
collision between `/nix/store/6pn73z7z47dzqw4fhk3ij0dzs8ph4avf-redshift-1.12/bin/redshift' and `/nix/store/bh25lwyc7dx8h6kp5wvh5yg2kqxg6acp-redshift-wlr-2019-08-24/bin/redshift'
created 8313 symlinks in user environment
building '/nix/store/1jxnyzic8mf7nmsjhd6q3cf1rvvrzasf-dbus-1.drv'...
building '/nix/store/in2gd2kdqg9armmfxnnpi52qmlcyjavr-unit-polkit.service.drv'...
building '/nix/store/m83yx2kvpjnmyp7zm3h83d1m27jg8755-unit-systemd-fsck-.service.drv'...
building '/nix/store/03y2k8wpqqgmbdi4vxdrc16fdpx73zhl-unit-dbus.service.drv'...
building '/nix/store/yhnd0iivxjay8bhc9hfypz30cjarr76z-unit-dbus.service.drv'...
building '/nix/store/1ib2jrmhir20cxqmbjb08n8xklq16qki-user-units.drv'...
building '/nix/store/x6hvxw91s0xpaskvsx9a58hp51zl8w1s-system-units.drv'...
48365 blocks
building '/nix/store/lfacxj4x46ndvm6h3vf8nv7yb6hwafhb-etc.drv'...
building '/nix/store/fyhhkx198bf1qyc68lzg28qmgv6akdsj-nixos-system-church-21.03pre244932.84d74ae9c9c.drv'...
stopping the following units: cpufreq.service, docker.service, docker.socket, hoogle.service
NOT restarting the following changed units: systemd-fsck@dev-disk-by\x2duuid-E38E\x2dF3A6.service
activating the configuration...
setting up /etc...
reloading user units for munksgaard...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: cpufreq.service, docker.socket

[munksgaard@church:~]$ rm -r ~/.rustup/

[munksgaard@church:~]$ rustup update nightly
info: syncing channel updates for 'nightly-x86_64-unknown-linux-gnu'
info: latest update on 2020-10-02, rust version 1.48.0-nightly (154f1f544 2020-10-02)
info: downloading component 'cargo'
info: downloading component 'clippy'
info: downloading component 'rust-docs'
info: downloading component 'rust-std'
info: downloading component 'rustc'
info: downloading component 'rustfmt'
info: installing component 'cargo'
info: installing component 'clippy'
info: installing component 'rust-docs'
info: installing component 'rust-std'
 21.9 MiB /  21.9 MiB (100 %)  14.5 MiB/s in  1s ETA:  0s
info: installing component 'rustc'
 54.8 MiB /  54.8 MiB (100 %)  15.9 MiB/s in  3s ETA:  0s
info: installing component 'rustfmt'

  nightly-x86_64-unknown-linux-gnu installed - (error reading rustc version)

info: default toolchain set to 'nightly-x86_64-unknown-linux-gnu'

[munksgaard@church:~]$ realpath $(which rustup)
/nix/store/2syaznc6mbxyfhdds8fdq8svjwp8mx7z-rustup-1.21.1/bin/rustup

[munksgaard@church:~]$ nix-shell -p rustup

[nix-shell:~]$ realpath $(which rustup)
/nix/store/35q98pmgsh7h6kh9i0apmgwynyzsgql7-rustup-1.22.1/bin/rustup
```
