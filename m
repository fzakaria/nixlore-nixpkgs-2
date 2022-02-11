From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building `spice-gtk` fails because it cannot find Python's `pyparsing`
Date: Fri, 11 Feb 2022 18:11:13 +0000
Message-ID: <159270.c1036482619@nixpkgs.nixlore.dev>
In-Reply-To: <159270@nixpkgs.nixlore.dev>
References: <159270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159270#issuecomment-1036482619
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
21[256355] 15:06:50 θ84° [romildo@romildo:/alt/nixpkgs-channels] nixos-unstable*
± git log --oneline | grep --color "spice: properly"
6df5d16d201 spice: properly test for existance of python modules
```
```console
6[532] θ89° [root:~]
# nixos-rebuild boot -I nixpkgs=/alt/nixpkgs-channels
building Nix...
[...]
subprojects/spice-common/meson.build:140:6: ERROR: Problem encountered: Python module pyparsing not found

A full log can be found at /build/spice-gtk-0.37/build/meson-logs/meson-log.txt
building '/nix/store/z0b1qkc650mb8ccsczja9hhhh63ji1n1-system-shutdown.drv'...
building '/nix/store/ymw83i4nlbzfv6zav64v7sj764755px9-teams_1.4.00.26453_amd64.deb.drv'...
error: builder for '/nix/store/mgs5j3b4baqjw322k7gfhx8if3wgssq3-spice-gtk-0.37.drv' failed with exit code 1
[...]
```
