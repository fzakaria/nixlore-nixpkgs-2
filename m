From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanagerapplet: 1.18.0 -> 1.20.0
Date: Mon, 08 Mar 2021 13:40:37 +0000
Message-ID: <115415.c792763477@nixpkgs.nixlore.dev>
In-Reply-To: <115415@nixpkgs.nixlore.dev>
References: <115415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115415#issuecomment-792763477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115415` at 4957eaf7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built:

- gnome3.gnome-control-center <https://gist.github.com/d0c134a14b58f26117c52abeed9a8de3> (gnome3.gnome_control_center)
- networkmanagerapplet <https://gist.github.com/e8b5c97e153b38dd971a5f6dbf39de61> (gnome3.networkmanagerapplet)
- pantheon.elementary-greeter <https://gist.github.com/3736a2a1fc0fe771ec413a39d9ed066e>
- pantheon.switchboard-plug-network <https://gist.github.com/d3e07a3d0a9d36341b8cbec3e09f25a7>
- pantheon.switchboard-with-plugs <https://gist.github.com/5a8cdfb7b62c3ca658dfe36a22e42baa>
- pantheon.wingpanel-applications-menu <https://gist.github.com/82efd6503112031cd0a4a678dec7ce40>
- pantheon.wingpanel-with-indicators <https://gist.github.com/77201dc41ceaa7df791768acc27d6025>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/network-manager/applet/default.nix:84:5:
```
   |
84 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/tools/networking/network-manager/applet/default.nix:24:3:
```
   |
24 | , glib
   |   ^
```
- warning: unused-argument

Unused argument: `mobile-broadband-provider-info`.
Near pkgs/tools/networking/network-manager/applet/default.nix:14:3:
```
   |
14 | , mobile-broadband-provider-info
   |   ^
```
