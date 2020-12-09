From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-notifyd is not started by dbus
Date: Wed, 09 Dec 2020 22:20:14 +0000
Message-ID: <106494.c742099790@nixpkgs.nixlore.dev>
In-Reply-To: <106494@nixpkgs.nixlore.dev>
References: <106494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106494#issuecomment-742099790
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated channel, problem still appears.

```
λ /nix/store/ nix-shell -p nix-info --run "nix-info -m"                                                                                            /nix/store
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.12, NixOS, 20.09.2190.78dc359abf8 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.9`
 - channels(dminuoso): `"nixos-unstable-21.03pre253635.2247d824fe0, nixpkgs-unstable-21.03pre250093.0da76dab4c2, nixpkgs-20.09beta992.7badbf18c45, nixpkgs-static"`
 - channels(root): `"nixos-20.09.2190.78dc359abf8, nixos-hardware, home-manager, nixos-unstable-21.03pre250162.34ad166a830, nixpkgs-unstable-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/home/dminuoso/.nix-defexpr/channels/nixpkgs`

```

I also see the following message in the dbus-daemon journal:
```
Dec 09 23:17:19 Verleihnix dbus-daemon[2148]: [session uid=1000 pid=2148] Activation via systemd failed for unit 'xfce4-notifyd.service': Unit xfce4-notifyd.service not found.
```
