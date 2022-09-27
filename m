From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Tue, 27 Sep 2022 21:02:14 +0000
Message-ID: <182618.c1260050046@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#issuecomment-1260050046
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding fish to the test VM config is even worse than on my real machine. For some reason, not even GNOME Shell has XDG_DATA_DIRS set correctly, whereas on my PC it only seems to affect terminal emulators. Using the following config snippet:


FYI, I'm on the `gnome` branch, at commit `d717ca2f169ac54219335fa0f9f2a0159f1eb637`, using `fish`, and here's my `XDG_DATA_DIRS` from `gnome-console`:

```sh
echo $XDG_DATA_DIRS                                                        
/nix/store/52xb8j36rssw7gmyc5v73br2b7cd9n3p-gnome-console-42.2/share:/nix/store/dgqyxj46fndf27476n3880gzxndpyrlj-gtk+3-3.24.34/share/gsettings-schemas/gtk+3-3.24.34:/nix/store/9a8x5v2i7ivv8f660rgd0py0xmc8l5ri-gsettings-desktop-schemas-43.0/share/gsettings-schemas/gsettings-desktop-schemas-43.0:/nix/store/52xb8j36rssw7gmyc5v73br2b7cd9n3p-gnome-console-42.2/share/gsettings-schemas/gnome-console-42.2:/nix/var/nix/profiles/default/share:/etc/profiles/per-user/paulg/share:/usr/share/ubuntu:/usr/local/share:/usr/share:/var/lib/snapd/desktop:/nix/store/k62x78zf1k725mc42qyxirwpk2zafay5-gnome-mimeapps/share:/nix/store/4dwh761g9g543wg27n5xgj1dcrdd2gni-desktops/share:/home/paulg/.nix-profile/share:/etc/profiles/per-user/paulg/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share:/nix/store/v2n491y6x9qyxcd8xv6724n24ym7lv2a-gnome-shell-43.0/share/gsettings-schemas/gnome-shell-43.0:/nix/store/y7qnk01p7a52hc2f3n3dn4hzfcp8h4pw-gnome-shell-extensions-43.0/share/gsettings-schemas/gnome-shell-extensions-43.0:/nix/store/m7vsl50gzb7kvkxdrl8f2n3rw707q4bd-gnome-session-43.0/share:/nix/store/9a8x5v2i7ivv8f660rgd0py0xmc8l5ri-gsettings-desktop-schemas-43.0/share/gsettings-schemas/gsettings-desktop-schemas-43.0:/nix/store/dgqyxj46fndf27476n3880gzxndpyrlj-gtk+3-3.24.34/share/gsettings-schemas/gtk+3-3.24.34:/nix/store/jwj391rx2f4fxmf9zmmrqyqzms7cqyiv-gnome-settings-daemon-43.0/share/gsettings-schemas/gnome-settings-daemon-43.0:/nix/store/m7vsl50gzb7kvkxdrl8f2n3rw707q4bd-gnome-session-43.0/share/gsettings-schemas/gnome-session-43.0:/nix/store/v2n491y6x9qyxcd8xv6724n24ym7lv2a-gnome-shell-43.0/share
```

I don't know exactly what is supposed to be here, but it looks like what I get from another machine on NixOS 22.05, so I'm guessing this is what is supposed to be here.
