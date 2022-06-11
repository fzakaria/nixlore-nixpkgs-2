From: "hansemschnokeloch" <hansemschnokeloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware workstation / player font issue (square characters instead of text)
Date: Sat, 11 Jun 2022 11:59:25 +0000
Message-ID: <177270.c1152911182@nixpkgs.nixlore.dev>
In-Reply-To: <177270@nixpkgs.nixlore.dev>
References: <177270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177270#issuecomment-1152911182
X-GitHub-Login: hansemschnokeloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I launched vmware with FC_DEBUG=8, but I'm not able to interpret these errors messages, hope this can help

```
FC_DEBUG=8
adding fonts from /usr/share/fonts
cache scan dir /usr/share/fonts
adding fonts from /home/pascal/.local/share/fonts
cache scan dir /home/pascal/.local/share/fonts
adding fonts from /home/pascal/.fonts
cache scan dir /home/pascal/.fonts
FontSet 0 of 0
/nix/store/v5yhx9hp13dy9hzil83xwgbrzp7c8gni-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so: undefined symbol: g_log_structured_standard
Failed to load module: /nix/store/v5yhx9hp13dy9hzil83xwgbrzp7c8gni-dconf-0.40.0-lib/lib/gio/modules/libdconfsettings.so
'g_io_module_load': /nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgioenvironmentproxy.so: undefined symbol: g_io_module_load
Failed to load module: /nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgioenvironmentproxy.so
/nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgiognomeproxy.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgiognomeproxy.so
/nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgiognutls.so: undefined symbol: g_byte_array_steal
Failed to load module: /nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgiognutls.so
/nix/store/jang67xg1fidp5zpd146f3v14978hhwr-vmware-workstation-16.2.3/lib/vmware/lib/libstdc++.so.6/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/p9p9wbgfjc6v23q9lrp5p4201h4pzcgr-libproxy-0.4.17/lib/libproxy.so.1)
Failed to load module: /nix/store/z4yprly9sv4gp672nxizig0x5dn5bd8c-glib-networking-2.72.0/lib/gio/modules/libgiolibproxy.so
/nix/store/dbqgkps4h076lkavi46ms3zzwl8q2wnv-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/dbqgkps4h076lkavi46ms3zzwl8q2wnv-gvfs-1.50.2/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/dbqgkps4h076lkavi46ms3zzwl8q2wnv-gvfs-1.50.2/lib/gvfs/libgvfscommon.so: undefined symbol: g_task_set_name
Failed to load module: /nix/store/dbqgkps4h076lkavi46ms3zzwl8q2wnv-gvfs-1.50.2/lib/gio/modules/libgvfsdbus.so
```
