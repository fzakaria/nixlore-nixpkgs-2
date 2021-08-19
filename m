From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud not worked
Date: Thu, 19 Aug 2021 23:37:06 +0000
Message-ID: <134679.c902321206@nixpkgs.nixlore.dev>
In-Reply-To: <134679@nixpkgs.nixlore.dev>
References: <134679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134679#issuecomment-902321206
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kira-bruneau

   mhmm on nixos 21.05 with mangohud from unstable i get:
- system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.05.2521.7bbca9877ca (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2521.7bbca9877ca, nixos-hardware, nixos-unstable-21.11pre309670.253aecf69ed"`
 - channels(kaine): `"home-manager-21.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
vkcube: /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/ag4r80ffsdmq08ngvsbw4kz18kzxbvr4-mangohud-0.6.5/lib/mangohud/libMangoHud.so)
vkcube: /nix/store/gk42f59363p82rg2wv2mfy71jn5w4q4c-glibc-2.32-48/lib/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/lg104nh0szci8slz5z6494m457jm5y3p-gcc-10.3.0-lib/lib/libstdc++.so.6)
```
and I [can't get a display manager to run on nixos-unstable](https://github.com/NixOS/nixpkgs/issues/73095#issuecomment-804591591) :/

also `libXNVCtrl.so.0` is for me also not on `/run/opengl-driver/lib`

@dan4ik605743 what does your mangohud config look like? i am a little bit surprised to see the mangohud window anyways, even if it is empty
