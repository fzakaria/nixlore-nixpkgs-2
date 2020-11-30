From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: 4.12.6 -> 4.13.3
Date: Mon, 30 Nov 2020 22:44:31 +0000
Message-ID: <105486.c736100665@nixpkgs.nixlore.dev>
In-Reply-To: <105486@nixpkgs.nixlore.dev>
References: <105486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105486#issuecomment-736100665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105486` [1](https://github.com/Mic92/nixpkgs-review) on darwin

  17 packages marked as broken and skipped:

- almanah
- atom
- atom-beta
- gnome-recipes
- gnome3.nautilus-python
- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- pympress
- python37Packages.python-vlc
- python38Packages.python-vlc
- python39Packages.python-vlc

  6 packages failed to build:

- enum4linux
- python37Packages.pysmbc
- python38Packages.pysmbc
- python39Packages.pysmbc
- samba (samba4)
- sambaFull (samba4Full)

samba:
```
[2217/3551] Compiling nsswitch/wb_reqtrans.c
[2218/3551] Compiling lib/ldb/pyldb_util.c
../../source3/libsmb/libsmb_stat.c:105:6: error: no member named 'st_atim' in 'struct stat'
        st->st_atim = access_time_ts;
        ~~  ^
../../source3/libsmb/libsmb_stat.c:106:6: error: no member named 'st_ctim' in 'struct stat'
        st->st_ctim = change_time_ts;
        ~~  ^
../../source3/libsmb/libsmb_stat.c:107:6: error: no member named 'st_mtim' in 'struct stat'
        st->st_mtim = write_time_ts;
        ~~  ^
../../source3/libsmb/libsmb_stat.c:114:6: error: no member named 'st_atim' in 'struct stat'
        st->st_atim = stex->st_ex_atime;
        ~~  ^
../../source3/libsmb/libsmb_stat.c:115:6: error: no member named 'st_ctim' in 'struct stat'
        st->st_ctim = stex->st_ex_ctime;
        ~~  ^
../../source3/libsmb/libsmb_stat.c:116:6: error: no member named 'st_mtim' in 'struct stat'
        st->st_mtim = stex->st_ex_mtime;
        ~~  ^
6 errors generated.
```
