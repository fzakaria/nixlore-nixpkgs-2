From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.5.0 -> 1.5.1
Date: Thu, 11 Feb 2021 23:11:03 +0000
Message-ID: <111605.c777854739@nixpkgs.nixlore.dev>
In-Reply-To: <111605@nixpkgs.nixlore.dev>
References: <111605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111605#issuecomment-777854739
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to update I get the following Issue.


It wants to update fuzzel
```
  /nix/store/lnr40av67dakzv7gqigw3crqyjv3a40n-wlroots-5e19e0053a5800252a27ce127fd015d641ee2e9e.drv
  /nix/store/5f50na1glsb2bgq66np44q31a5ad1ddb-fuzzel-1.5.1.drv
  /nix/store/0a58whiwdz2lfj31y26lpfk1k0qy50ll-user-environment.drv
  /nix/store/cyqhcdk32wq02igfm6ks02gpp0jbh8sf-etc.drv
```

but fails at wlroots weirdly
```
building '/nix/store/lnr40av67dakzv7gqigw3crqyjv3a40n-wlroots-5e19e0053a5800252a27ce127fd015d641ee2e9e.drv'...
```

```
Dependency wayland-server found: NO found 1.18.0 but need: '>=1.19'
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency wayland-server found: NO

meson.build:92:0: ERROR: Invalid version of dependency, need 'wayland-server' ['>=1.19'] found '1.18.0'.

```
