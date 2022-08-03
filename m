From: "fnxln" <fnxln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ValueError: Namespace Gtk not available - grapejuice 5.2.2 - NixosUnstable
Date: Wed, 03 Aug 2022 14:11:18 +0000
Message-ID: <184583.c1204004165@nixpkgs.nixlore.dev>
In-Reply-To: <184583@nixpkgs.nixlore.dev>
References: <184583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184583#issuecomment-1204004165
X-GitHub-Login: fnxln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ater doing:
`nix-store --add  /nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13`
fixes te issue with the wine path, gonna send the pull request for the gtk3
```
[WARNING] grapejuice/grapejuice_common.wine.wineprefix_roblox:- Failed to locate Roblox executable: RobloxPlayerLauncher.exe
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Loading registry file /nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/lib/python3.10/site-packages/grapejuice_common/assets/disable_mime_assoc.reg into the wineprefix
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Using Wine home '/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13'
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Applying environment: {"WINEDLLOVERRIDES": "dxdiagn=;winemenubuilder.exe=", "WINEPREFIX": "~/.local/share/grapejuice/prefixes/player", "WINEARCH": "win64", "WINEDEBUG": "-all", "PATH": "/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13/bin:/nix/store/ybps94zay81z3w2y39jl3dflqjyz5rjm-xdg-user-dirs-0.17/bin:/nix/store/bmczxdg90m56x5nj2nn94495b8iv70yl-xdg-utils-unstable-2020-10-21/bin:/nix/store/5mmkbqnln6afc4ayy00bhsai4gbaj49p-wine-wow-7.13/bin:/nix/store/zy95fnvwhrnjvcdhrn3pc6caz4b4cfcf-winetricks-20220411/bin:/nix/store/45m3iddfd7dp2p9xqr3ca1jd4l8av64k-pciutils-3.7.0/bin:/nix/store/12gyh6cmmb8qxybja14bqwlljykzb3h4-glxinfo-8.4.0/bin:/nix/store/9wa02q541sxq7372f8zv27rl57aribxj-python3-3.10.5/bin:/nix/store/fxmg8gc0hj2n4dp90crlr7wpcqdajw3g-grapejuice-5.2.2/bin:/nix/store/98yxg9hini5g447991x6l8iyp4q5pdfv-cairo-1.16.0-dev/bin:/nix/store/w8x0r0vydb2lfamnc35cji29di1rxxrs-freetype-2.12.1-dev/bin:/nix/store/ph4zzcfry5ca23b4y3i6ii3269qln61v-bzip2-1.0.8-bin/bin:/nix/store/jz6mwi3daijg54nz0g8lj7q46vsni9iq-libpng-apng-1.6.37-dev/bin:/nix/store/3fray0gx8gjlpn6sgxi1fn8ndnf0qag3-fontconfig-2.14.0-bin/bin:/nix/store/4plmnvvw36cp32q2sdj9yznjl6aqhsqn-expat-2.4.8-dev/bin:/nix/store/n67ad60ij5d8wf4abssl0p10vbyam0j4-glib-2.72.3-dev/bin:/nix/store/iv39qb1rhvfz785ag5w1is9jwdrqgz5p-gettext-0.21/bin:/nix/store/ixqnd4qa965ffpmdrg23l1lwaxv3xyvx-glib-2.72.3-bin/bin:/nix/store/669lf2hgb3q4p21rfvzmf9cwh2paxsfp-python3.10-wheel-0.37.1/bin:/nix/store/yc9xsm8jcmniphyiz962am5l568889si-python3.10-charset-normalizer-2.1.0/bin:/nix/store/wmbc37v498pxczk6gx8dmz6k71fdj5hx-python3.10-unidecode-1.3.4/bin:/run/wrappers/bin:~/.nix-profile/bin:/etc/profiles/per-user/[REDACTED]/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"}
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Using Wine home '/nix/store/3jwkxxn84frh11m2g513z94p6c4rss5a-wine-wow-7.13'
[INFO] grapejuice/grapejuice_common.wine.wineprefix_core_control:- Applying environment: {"WINEDLLOVERRIDES": "dxdiagn=;winemenubuilder.exe=", "WINEPREFIX": "~/.local/share/grapejuice/prefixes/player", "WINEARCH": "win64", "WINEDEBUG": "-all"}
```
