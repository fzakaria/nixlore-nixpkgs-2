From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'gnome-online-accounts': Signing in with Google account doesn't work
Date: Fri, 25 Nov 2022 14:33:38 +0000
Message-ID: <202862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202862
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If I open Gnome Settings and try to sign in with Google, nothing appears in the dialog:
![image](https://user-images.githubusercontent.com/33402194/204004970-ff38365f-b128-4ed6-a9e7-922a2d9bb75e.png)

If I run settings from terminal, try adding an account and then dismiss the empty dialog:
```
GLib-GIO: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)GLib-GIO: _g_io_module_get_default: Found default implementation dconf (DConfSettingsBackend) for ‘gsettings-backend’GLib: unsetenv() is not thread-safe and should not be used after threads are createdGLib-GIO: _g_io_module_get_default: Found default implementation gvfs (GDaemonVfs) for ‘gio-vfs’GLib: unsetenv() is not thread-safe and should not be used after threads are createdGoaBackend: Loading all providers: GoaBackend:  - googleGoaBackend:  - owncloudGoaBackend:  - windows_liveGoaBackend:  - exchangeGoaBackend:  - lastfmGoaBackend:  - imap_smtpGoaBackend:  - kerberosGoaBackend: activated kerberos providerGoaBackend:  - media-serverbwrap: Can't mkdir parents for /run/current-system/sw/share/fonts: No such file or directory
Failed to create account: Dialog was dismissed
(gnome-control-center:36149): online-accounts-cc-panel-WARNING **: 15:27:06.225: Error showing account: Child process exited with code 1
```
### Expected behavior
I should be able to sign in

### Notify maintainers

@maxeaubrey @hedning

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202862
