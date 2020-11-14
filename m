From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sat, 14 Nov 2020 01:05:11 +0000
Message-ID: <103746.c727105966@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-727105966
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit longer chunk of longs from this attempt.

<pre>Nov 13 19:55:48 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Wayland Session.
Nov 13 19:55:48 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Shell.
Nov 13 19:55:48 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Initial Setup Copy Worker being skipped.
Nov 13 19:55:48 kevinidea systemd[1115]: Reached target Session services which should run early before the graphical session is brought up.
Nov 13 19:55:48 kevinidea systemd[1115]: Starting Monitor Session leader for <font color="#404552">GNOME</font> Session...
Nov 13 19:55:48 kevinidea systemd[1115]: Started Monitor Session leader for <font color="#404552">GNOME</font> Session.
Nov 13 19:55:48 kevinidea systemd[1115]: Reached target Tasks to be run before <font color="#404552">GNOME</font> Session starts.
Nov 13 19:55:48 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Session Manager (session: gnome)...
Nov 13 19:55:48 kevinidea gnome-session[1154]: gnome-session-binary[1154]: WARNING: Could not parse desktop file ignore-lid-switch-tweak.desktop or it references a not found TryExec binary
Nov 13 19:55:48 kevinidea gnome-session-binary[1154]: <font color="#D7D75F">**WARNING: Could not parse desktop file ignore-lid-switch-tweak.desktop or it references a not found TryExec binary**</font>
Nov 13 19:55:48 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:48 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:48 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:48 kevinidea gnome-keyring-daemon[1167]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea gnome-keyring-daemon[1165]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea .gnome-keyring-[1167]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea gnome-keyring-daemon[1166]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea .gnome-keyring-[1165]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea .gnome-keyring-[1166]: **couldn&apos;t access control socket: /run/user/1000/keyring/control: No such file or directory**
Nov 13 19:55:48 kevinidea gnome-keyring-ssh.desktop[1166]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Nov 13 19:55:48 kevinidea gnome-keyring-secrets.desktop[1165]: SSH_AUTH_SOCK=/run/user/1000/keyring/ssh
Nov 13 19:55:48 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> Session Manager (session: gnome).
Nov 13 19:55:48 kevinidea systemd[1115]: app-gnome-gnome\x2dkeyring\x2dsecrets-1164.scope: Succeeded.
Nov 13 19:55:48 kevinidea systemd[1115]: app-gnome-gnome\x2dkeyring\x2dssh-1159.scope: Succeeded.
Nov 13 19:55:48 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Session Manager is ready.
Nov 13 19:55:48 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Shell on Wayland...
Nov 13 19:55:48 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Shell on X11...
Nov 13 19:55:48 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:48 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:48 kevinidea systemd[1115]: **org.gnome.Shell@x11.service: Control process exited, code=exited, status=2/INVALIDARGUMENT**
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Skipped due to &apos;exec-condition&apos;.
Nov 13 19:55:48 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Shell on X11 being skipped.
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Scheduled restart job, restart counter is at 1.
Nov 13 19:55:48 kevinidea systemd[1115]: Stopped <font color="#404552">GNOME</font> Shell on X11.
Nov 13 19:55:48 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Shell on X11...
Nov 13 19:55:48 kevinidea systemd[1115]: **org.gnome.Shell@x11.service: Control process exited, code=exited, status=2/INVALIDARGUMENT**
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Skipped due to &apos;exec-condition&apos;.
Nov 13 19:55:48 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Shell on X11 being skipped.
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Scheduled restart job, restart counter is at 2.
Nov 13 19:55:48 kevinidea systemd[1115]: Stopped <font color="#404552">GNOME</font> Shell on X11.
Nov 13 19:55:48 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Shell on X11...
Nov 13 19:55:48 kevinidea systemd[1115]: **org.gnome.Shell@x11.service: Control process exited, code=exited, status=2/INVALIDARGUMENT**
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Skipped due to &apos;exec-condition&apos;.
Nov 13 19:55:48 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Shell on X11 being skipped.
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Scheduled restart job, restart counter is at 3.
Nov 13 19:55:48 kevinidea systemd[1115]: Stopped <font color="#404552">GNOME</font> Shell on X11.
Nov 13 19:55:48 kevinidea systemd[1115]: <font color="#D7D75F">**org.gnome.Shell@x11.service: Start request repeated too quickly.**</font>
Nov 13 19:55:48 kevinidea systemd[1115]: org.gnome.Shell@x11.service: Skipped due to &apos;exec-condition&apos;.
Nov 13 19:55:48 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Shell on X11 being skipped.
Nov 13 19:55:48 kevinidea systemd[1115]: app-gnome-xdg\x2duser\x2ddirs-1175.scope: Succeeded.
Nov 13 19:55:48 kevinidea systemd[1115]: app-gnome-pulseaudio-1177.scope: Succeeded.
Nov 13 19:55:49 kevinidea .gnome-shell-wr[1179]: **Enabling experimental feature &apos;scale-monitor-framebuffer&apos;**
Nov 13 19:55:49 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**Failed to initialize accelerated iGPU/dGPU framebuffer sharing: Do not want to use software renderer (llvmpipe (LLVM 9.0.1, 256 bits)), fall**</font><font color="#404552">&gt;</font>
Nov 13 19:55:49 kevinidea kernel: IPv6: ADDRCONF(NETDEV_CHANGE): enp0s20u1u3: link becomes ready
Nov 13 19:55:49 kevinidea kernel: r8152 4-1.3:1.0 enp0s20u1u3: carrier on
Nov 13 19:55:49 kevinidea avahi-daemon[937]: Joining mDNS multicast group on interface enp0s20u1u3.IPv6 with address fe80::4335:e2dc:af72:8556.
Nov 13 19:55:49 kevinidea avahi-daemon[937]: New relevant interface enp0s20u1u3.IPv6 for mDNS.
Nov 13 19:55:49 kevinidea avahi-daemon[937]: Registering new address record for fe80::4335:e2dc:af72:8556 on enp0s20u1u3.*.
Nov 13 19:55:49 kevinidea gnome-shell[1179]: libinput error: event17 - Wacom Intuos PT S Pad: libinput bug: missing tablet capabilities: pen resolution. Ignoring this device.
Nov 13 19:55:49 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.Daemon&apos; unit=&apos;gvfs-daemon.service&apos; requested by &apos;:1.13&apos; (uid=1000 <font color="#404552">&gt;</font>
Nov 13 19:55:49 kevinidea systemd[1115]: Starting Virtual filesystem service...
Nov 13 19:55:49 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.Daemon&apos;
Nov 13 19:55:49 kevinidea systemd[1115]: Started Virtual filesystem service.
Nov 13 19:55:49 kevinidea gnome-shell[1179]: WARNING: Kernel has no file descriptor comparison support: Function not implemented
Nov 13 19:55:49 kevinidea kernel: fuse: init (API version 7.31)
Nov 13 19:55:49 kevinidea systemd[1]: Mounting FUSE Control File System...
Nov 13 19:55:49 kevinidea systemd[1]: Mounted FUSE Control File System.
Nov 13 19:55:49 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.a11y.Bus&apos; unit=&apos;at-spi-dbus-bus.service&apos; requested by &apos;:1.16&apos; (uid=1000 pi<font color="#404552">&gt;</font>
Nov 13 19:55:49 kevinidea systemd[1115]: Starting Accessibility services bus...
Nov 13 19:55:49 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.a11y.Bus&apos;
Nov 13 19:55:49 kevinidea systemd[1115]: Started Accessibility services bus.
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi] Extension &quot;SECURITY&quot; is not recognized
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi] Only the following extensions can be run-time disabled:
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    Generic Event Extension
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    MIT-SHM
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    XTEST
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    XINERAMA
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    XFIXES
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    RENDER
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    RANDR
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    COMPOSITE
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    DAMAGE
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    MIT-SCREEN-SAVER
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    DOUBLE-BUFFER
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    RECORD
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    DPMS
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    X-Resource
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    XVideo
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    XVideo-MotionCompensation
Nov 13 19:55:50 kevinidea gnome-shell[1239]: [mi]    GLX
Nov 13 19:55:50 kevinidea gnome-shell[1239]: libEGL warning: DRI2: failed to create dri screen
Nov 13 19:55:50 kevinidea gnome-shell[1239]: libEGL warning: DRI2: failed to create dri screen
Nov 13 19:55:50 kevinidea gnome-shell[1239]: glamor: No eglstream capable devices found
Nov 13 19:55:50 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**Some code accessed the property &apos;CredentialManager&apos; on the module &apos;credentialManager&apos;. That property was defined with &apos;let&apos; or &apos;const&apos; insid**</font><font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea .gnome-shell-wr[1179]: **Skipping parental controls support as it’s disabled**
Nov 13 19:55:50 kevinidea .gnome-shell-wr[1179]: **Unset XDG_SESSION_ID, getCurrentSessionProxy() called outside a user session. Asking logind directly.**
Nov 13 19:55:50 kevinidea .gnome-shell-wr[1179]: **Will monitor session 1**
Nov 13 19:55:50 kevinidea .gnome-shell-wr[1179]: **Failed to launch ibus-daemon: Failed to execute child process “ibus-daemon” (No such file or directory)**
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.freedesktop.impl.portal.PermissionStore&apos; unit=&apos;xdg-permission-store.servic<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea systemd[1115]: Starting sandboxed app permission store...
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.gnome.Shell.CalendarServer&apos; requested by &apos;:1.13&apos; (uid=1000 pid=1179 comm=&quot;/nix/store/z1<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.freedesktop.impl.portal.PermissionStore&apos;
Nov 13 19:55:50 kevinidea systemd[1115]: Started sandboxed app permission store.
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gnome.evolution.dataserver.Sources5&apos; unit=&apos;evolution-source-registry.servi<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea systemd[1115]: Starting Evolution source registry...
Nov 13 19:55:50 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.UPower&apos; unit=&apos;upower.service&apos; requested by &apos;:1.20&apos; (uid=1000 pid=1179 comm=&quot;/nix/s<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea systemd[1]: Starting Daemon for power management...
Nov 13 19:55:50 kevinidea systemd[1115]: Starting Sound Service...
Nov 13 19:55:50 kevinidea avahi-daemon[937]: Leaving mDNS multicast group on interface enp0s20u1u3.IPv6 with address fe80::4335:e2dc:af72:8556.
Nov 13 19:55:50 kevinidea avahi-daemon[937]: Joining mDNS multicast group on interface enp0s20u1u3.IPv6 with address 2002:95f8:b674:1:8da9:1200:4f70:f250.
Nov 13 19:55:50 kevinidea avahi-daemon[937]: Registering new address record for 2002:95f8:b674:1:8da9:1200:4f70:f250 on enp0s20u1u3.*.
Nov 13 19:55:50 kevinidea avahi-daemon[937]: Withdrawing address record for fe80::4335:e2dc:af72:8556 on enp0s20u1u3.
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.gnome.OnlineAccounts&apos; requested by &apos;:1.20&apos; (uid=1000 pid=1257 comm=&quot;/nix/store/mf91dr2v<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;ca.desrt.dconf&apos; requested by &apos;:1.20&apos; (uid=1000 pid=1257 comm=&quot;/nix/store/mf91dr2vcqwh6p2dwf<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.GeoClue2&apos; unit=&apos;geoclue.service&apos; requested by &apos;:1.20&apos; (uid=1000 pid=1179 comm=&quot;/ni<font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;ca.desrt.dconf&apos;
Nov 13 19:55:50 kevinidea systemd[1]: Starting Location Lookup Service...
Nov 13 19:55:50 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.RealtimeKit1&apos; unit=&apos;rtkit-daemon.service&apos; requested by &apos;:1.23&apos; (uid=1000 pid=1263 <font color="#404552">&gt;</font>
Nov 13 19:55:50 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.evolution.dataserver.Sources5&apos;
Nov 13 19:55:50 kevinidea systemd[1115]: Started Evolution source registry.
Nov 13 19:55:50 kevinidea systemd[1]: Starting RealtimeKit Scheduling Policy Service...
Nov 13 19:55:50 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.RealtimeKit1&apos;
Nov 13 19:55:50 kevinidea systemd[1]: Started RealtimeKit Scheduling Policy Service.
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Successfully called chroot.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Successfully dropped privileges.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Successfully limited resources.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Running.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Canary thread running.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Watchdog thread running.</font>
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: Successfully made thread 1263 of process 1263 owned by &apos;kevincox&apos; high priority at nice level -11.
Nov 13 19:55:50 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 1 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gnome.evolution.dataserver.Calendar8&apos; unit=&apos;evolution-calendar-factory.ser<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Evolution calendar service...
Nov 13 19:55:51 kevinidea polkitd[1081]: **Registered Authentication Agent for unix-session:1 (system bus name :1.20 [/nix/store/z1j4c8745bksny76k0j78hcvki2d91i7-gnome-shell-3.38.1/bin/gnome-**<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.Shell.CalendarServer&apos;
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.GeoClue2&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started Location Lookup Service.
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.ModemManager1&apos; unit=&apos;dbus-org.freedesktop.ModemManager1.service&apos; requested by &apos;:1.<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1]: Starting Modem Manager...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.freedesktop.Telepathy.AccountManager&apos; requested by &apos;:1.23&apos; (uid=1000 pid=1179 comm=&quot;/ni<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea ModemManager[1290]: &lt;info&gt;  ModemManager (version 1.12.10) starting in system bus...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.UDisks2VolumeMonitor&apos; unit=&apos;gvfs-udisks2-volume-monitor.service&apos; r<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 1 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Virtual filesystem service - disk device monitor...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.freedesktop.Telepathy.AccountManager&apos;
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: Successfully made thread 1304 of process 1263 owned by &apos;kevincox&apos; RT at priority 5.
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 2 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea .goa-daemon-wra[1266]: **goa-daemon version 3.37.90 starting**
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.ModemManager1&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started Modem Manager.
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.UDisks2&apos; unit=&apos;udisks2.service&apos; requested by &apos;:1.30&apos; (uid=1000 pid=1308 comm=&quot;/nix<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.evolution.dataserver.Calendar8&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Evolution calendar service.
Nov 13 19:55:51 kevinidea systemd[1]: Starting Disk Manager...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.gnome.Identity&apos; requested by &apos;:1.27&apos; (uid=1000 pid=1266 comm=&quot;/nix/store/wmwz46avda2x1i<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea udisksd[1320]: **udisks daemon version 2.8.4 starting**
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.Identity&apos;
Nov 13 19:55:51 kevinidea udisksd[1320]: <font color="#D7D75F">**Failed to load config files: Failed to get contents of the config dir (/etc/libblockdev/conf.d/)Error opening directory “/etc/libblockdev/conf.d/”: **</font><font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.OnlineAccounts&apos;
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gnome.evolution.dataserver.AddressBook10&apos; unit=&apos;evolution-addressbook-fact<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Evolution address book service...
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 2 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: Successfully made thread 1341 of process 1263 owned by &apos;kevincox&apos; RT at priority 5.
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 3 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 3 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: Successfully made thread 1348 of process 1263 owned by &apos;kevincox&apos; RT at priority 5.
Nov 13 19:55:51 kevinidea rtkit-daemon[1276]: <font color="#8A8A8A">Supervising 4 threads of 1 processes of 1 users.</font>
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.UDisks2&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started Disk Manager.
Nov 13 19:55:51 kevinidea udisksd[1320]: **Acquired the name org.freedesktop.UDisks2 on the system message bus**
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.UDisks2VolumeMonitor&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Virtual filesystem service - disk device monitor.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.GoaVolumeMonitor&apos; unit=&apos;gvfs-goa-volume-monitor.service&apos; requested<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Virtual filesystem service - <font color="#404552">GNOME</font> Online Accounts monitor...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.evolution.dataserver.AddressBook10&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Evolution address book service.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.GoaVolumeMonitor&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Virtual filesystem service - <font color="#404552">GNOME</font> Online Accounts monitor.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.MTPVolumeMonitor&apos; unit=&apos;gvfs-mtp-volume-monitor.service&apos; requested<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Virtual filesystem service - Media Transfer Protocol monitor...
Nov 13 19:55:51 kevinidea systemd[1115]: Started Sound Service.
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSource/VENDOR/LDAC
Nov 13 19:55:51 kevinidea pulseaudio[1263]: E: [pulseaudio] backend-ofono.c: Failed to register as a handsfree audio agent with ofono: org.freedesktop.DBus.Error.ServiceUnknown: The name or<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSource/VENDOR/APTXHD
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSource/VENDOR/APTX
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSource/AAC
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSource/SBC
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSink/VENDOR/APTXHD
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSink/VENDOR/APTX
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSink/AAC
Nov 13 19:55:51 kevinidea bluetoothd[938]: Endpoint registered: sender=:1.37 path=/MediaEndpoint/A2DPSink/SBC
Nov 13 19:55:51 kevinidea kernel: Bluetooth: RFCOMM TTY layer initialized
Nov 13 19:55:51 kevinidea kernel: Bluetooth: RFCOMM socket layer initialized
Nov 13 19:55:51 kevinidea kernel: Bluetooth: RFCOMM ver 1.11
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.MTPVolumeMonitor&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Virtual filesystem service - Media Transfer Protocol monitor.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.GPhoto2VolumeMonitor&apos; unit=&apos;gvfs-gphoto2-volume-monitor.service&apos; r<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Virtual filesystem service - digital camera monitor...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.GPhoto2VolumeMonitor&apos;
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.GPhoto2VolumeMonitor&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Virtual filesystem service - digital camera monitor.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.AfcVolumeMonitor&apos; unit=&apos;gvfs-afc-volume-monitor.service&apos; requested<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Virtual filesystem service - Apple File Conduit monitor...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.AfcVolumeMonitor&apos;
Nov 13 19:55:51 kevinidea systemd[1115]: Started Virtual filesystem service - Apple File Conduit monitor.
Nov 13 19:55:51 kevinidea systemd[1]: systemd-rfkill.service: Succeeded.
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.PackageKit&apos; unit=&apos;packagekit.service&apos; requested by &apos;:1.20&apos; (uid=1000 pid=1179 comm<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea systemd[1]: Starting PackageKit Daemon...
Nov 13 19:55:51 kevinidea PackageKit[1406]: <font color="#8A8A8A">daemon start</font>
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.PackageKit&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started PackageKit Daemon.
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.gnome.Shell.Notifications&apos; requested by &apos;:1.13&apos; (uid=1000 pid=1179 comm=&quot;/nix/store/z1j<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea at-spi-bus-launcher[1230]: dbus-daemon[1230]: Activating service name=&apos;org.a11y.atspi.Registry&apos; requested by &apos;:1.0&apos; (uid=1000 pid=1179 comm=&quot;/nix/store/z1j4c8745bk<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea at-spi-bus-launcher[1230]: dbus-daemon[1230]: Successfully activated service &apos;org.a11y.atspi.Registry&apos;
Nov 13 19:55:51 kevinidea at-spi-bus-launcher[1420]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> Shell on Wayland.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Session is initialized.
Nov 13 19:55:51 kevinidea systemd[1115]: <font color="#404552">**GNOME**</font>** session X11 services is not active.**
Nov 13 19:55:51 kevinidea systemd[1115]: <font color="#D7D75F">**Dependency failed for **</font><font color="#404552">**GNOME**</font><font color="#D7D75F">** XSettings service.**</font>
Nov 13 19:55:51 kevinidea systemd[1115]: **org.gnome.SettingsDaemon.XSettings.service: Job org.gnome.SettingsDaemon.XSettings.service/start failed with result &apos;dependency&apos;.**
Nov 13 19:55:51 kevinidea systemd[1115]: **gnome-session-x11-services-ready.target: Job gnome-session-x11-services-ready.target/verify-active failed with result &apos;dependency&apos;.**
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Session (session: gnome).
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> XSettings target.
Nov 13 19:55:51 kevinidea systemd[1115]: Starting Signal initialization done to <font color="#404552">GNOME</font> Session Manager...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> accessibility service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> color management service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> date &amp; time service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> maintenance of expirable data service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> keyboard configuration service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> keyboard shortcuts service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> power management service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> printer notifications service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> RFKill support service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> FreeDesktop screensaver service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> file sharing service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> smartcard service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> sound sample caching service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> USB protection service...
Nov 13 19:55:51 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> Wacom tablet support service...
Nov 13 19:55:51 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.Shell.Notifications&apos;
Nov 13 19:55:51 kevinidea gnome-session-binary[1154]: **Entering running state**
Nov 13 19:55:51 kevinidea systemd[1115]: gnome-session-signal-init.service: Succeeded.
Nov 13 19:55:51 kevinidea systemd[1115]: Finished Signal initialization done to <font color="#404552">GNOME</font> Session Manager.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> file sharing service.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> accessibility service.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> maintenance of expirable data service.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> printer notifications service.
Nov 13 19:55:51 kevinidea gnome-session[1154]: gnome-session-binary[1154]: GnomeDesktop-WARNING: Could not create transient scope for PID 1484: GDBus.Error:org.freedesktop.DBus.Error.UnixPr<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea gnome-session-binary[1154]: <font color="#D7D75F">**GnomeDesktop-WARNING: Could not create transient scope for PID 1484: GDBus.Error:org.freedesktop.DBus.Error.UnixProcessIdUnknown: Proce**</font><font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.timedate1&apos; unit=&apos;dbus-org.freedesktop.timedate1.service&apos; requested by &apos;:1.41&apos; (uid<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea kernel: <font color="#8A8A8A">rfkill: input handler disabled</font>
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> FreeDesktop screensaver service.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> USB protection service.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> RFKill support service.
Nov 13 19:55:51 kevinidea systemd[1]: Starting Time &amp; Date Service...
Nov 13 19:55:51 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:51 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:51 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:51 kevinidea systemd[1115]: Started Application launched by gnome-session-binary.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> accessibility target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> maintenance of expirable data target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> printer notifications target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> RFKill support target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> FreeDesktop screensaver target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> file sharing target.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> USB protection target.
Nov 13 19:55:51 kevinidea systemd[1115]: Started GnuPG cryptographic agent and passphrase cache.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> smartcard service.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> smartcard target.
Nov 13 19:55:51 kevinidea gpg-agent[1552]: gpg-agent (GnuPG) 2.2.23 starting in supervised mode.
Nov 13 19:55:51 kevinidea gpg-agent[1552]: using fd 3 for std socket (/run/user/1000/gnupg/S.gpg-agent)
Nov 13 19:55:51 kevinidea gpg-agent[1552]: using fd 4 for ssh socket (/run/user/1000/gnupg/S.gpg-agent.ssh)
Nov 13 19:55:51 kevinidea gpg-agent[1552]: listening on: std=3 extra=-1 browser=-1 ssh=4
Nov 13 19:55:51 kevinidea gpg-agent.desktop[1491]: <font color="#D7D75F">**gpg-agent: a gpg-agent is already running - not starting a new one**</font>
Nov 13 19:55:51 kevinidea systemd[1115]: app-gnome-gpg\x2dagent-1491.scope: Succeeded.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> sound sample caching service.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> sound sample caching target.
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.UPower&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started Daemon for power management.
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.timedate1&apos;
Nov 13 19:55:51 kevinidea systemd[1]: Started Time &amp; Date Service.
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gsd-usb-protec[1458]: <font color="#D7D75F">**Failed to fetch USBGuard parameters: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.usbguard1 was not provided by any .**</font><font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea avahi-daemon[937]: Joining mDNS multicast group on interface enp0s20u1u3.IPv4 with address 192.168.0.184.
Nov 13 19:55:51 kevinidea avahi-daemon[937]: New relevant interface enp0s20u1u3.IPv4 for mDNS.
Nov 13 19:55:51 kevinidea avahi-daemon[937]: Registering new address record for 192.168.0.184 on enp0s20u1u3.IPv4.
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.resolve1&apos; unit=&apos;dbus-org.freedesktop.resolve1.service&apos; requested by &apos;:1.6&apos; (uid=0 <font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea dbus-daemon[972]: [system] Activation via systemd failed for unit &apos;dbus-org.freedesktop.resolve1.service&apos;: Unit dbus-org.freedesktop.resolve1.service not found.
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: **Error looking up permission: GDBus.Error:org.freedesktop.portal.Error.NotFound: No entry for geolocation**
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: **No permission to trigger offline updates: Polkit.Error: GDBus.Error:org.freedesktop.PolicyKit1.Error.Failed: Action org.freedesktop.packagek**<font color="#404552">&gt;</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**_clutter_stage_queue_event: assertion &apos;CLUTTER_IS_STAGE (stage)&apos; failed**</font>
Nov 13 19:55:51 kevinidea .gnome-shell-wr[1179]: <font color="#D7D75F">**clutter_do_event: Event does not have a stage: discarding.**</font>
Nov 13 19:55:51 kevinidea nscd[1003]: **1003 monitored file `/etc/resolv.conf` was written to**
Nov 13 19:55:51 kevinidea systemd[1]: Stopping Name Service Cache Daemon...
Nov 13 19:55:51 kevinidea systemd[1]: nscd.service: Succeeded.
Nov 13 19:55:51 kevinidea systemd[1]: Stopped Name Service Cache Daemon.
Nov 13 19:55:51 kevinidea systemd[1]: nscd.service: Consumed 16ms CPU time, received 0B IP traffic, sent 2.7K IP traffic.
Nov 13 19:55:51 kevinidea systemd[1]: Starting Name Service Cache Daemon...
Nov 13 19:55:51 kevinidea avahi-daemon[937]: Got SIGHUP, reloading.
Nov 13 19:55:51 kevinidea avahi-daemon[937]: <font color="#FF7474">**Failed to read /etc/avahi/services.**</font>
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring file `/etc/passwd` (1)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring directory `/etc` (2)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring file `/etc/group` (3)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring directory `/etc` (2)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring file `/etc/hosts` (4)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring directory `/etc` (2)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring file `/etc/resolv.conf` (5)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring directory `/etc` (2)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring file `/etc/services` (6)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 monitoring directory `/etc` (2)**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 disabled inotify-based monitoring for file `/etc/netgroup&apos;: No such file or directory**
Nov 13 19:55:51 kevinidea nscd[1630]: **1630 stat failed for file `/etc/netgroup&apos;; will try again later: No such file or directory**
Nov 13 19:55:51 kevinidea systemd[1]: Started Name Service Cache Daemon.
Nov 13 19:55:51 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> date &amp; time service.
Nov 13 19:55:51 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> date &amp; time target.
Nov 13 19:55:52 kevinidea gnome-shell[1676]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Nov 13 19:55:52 kevinidea gnome-shell[1676]: &gt; Warning:          Unsupported high keycode 372 for name &lt;I372&gt; ignored
Nov 13 19:55:52 kevinidea gnome-shell[1676]: &gt;                   X11 cannot support keycodes above 255.
Nov 13 19:55:52 kevinidea gnome-shell[1676]: &gt;                   This warning only shows for the first high keycode.
Nov 13 19:55:52 kevinidea gnome-shell[1676]: Errors from xkbcomp are not fatal to the X server
Nov 13 19:55:52 kevinidea dbus-daemon[972]: [system] Activating via systemd: service name=&apos;org.freedesktop.ColorManager&apos; unit=&apos;colord.service&apos; requested by &apos;:1.50&apos; (uid=1000 pid=1436 comm=&quot;<font color="#404552">&gt;</font>
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> color management service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> color management target.
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> Wacom tablet support service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Wacom tablet support target.
Nov 13 19:55:52 kevinidea systemd[1]: Starting Locale Service...
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> keyboard configuration service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> keyboard configuration target.
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> keyboard shortcuts service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> keyboard shortcuts target.
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> power management service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> power management target.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Session.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> Wayland Session (session: gnome).
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target Current graphical user session.
Nov 13 19:55:52 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Initial Setup being skipped.
Nov 13 19:55:52 kevinidea systemd[1115]: Condition check resulted in <font color="#404552">GNOME</font> Welcome Tour being skipped.
Nov 13 19:55:52 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating service name=&apos;org.gnome.Shell.Screencast&apos; requested by &apos;:1.53&apos; (uid=1000 pid=1441 comm=&quot;/nix/store/5fpcfn<font color="#404552">&gt;</font>
Nov 13 19:55:52 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.ColorManager&apos;
Nov 13 19:55:52 kevinidea systemd[1]: Started Manage, Install and Generate Color Profiles.
Nov 13 19:55:52 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Activating via systemd: service name=&apos;org.gtk.vfs.Metadata&apos; unit=&apos;gvfs-metadata.service&apos; requested by &apos;:1.64&apos; (uid=1<font color="#404552">&gt;</font>
Nov 13 19:55:52 kevinidea systemd[1115]: Starting Virtual filesystem metadata service...
Nov 13 19:55:52 kevinidea dbus-daemon[972]: [system] Successfully activated service &apos;org.freedesktop.locale1&apos;
Nov 13 19:55:52 kevinidea systemd[1]: Started Locale Service.
Nov 13 19:55:52 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gtk.vfs.Metadata&apos;
Nov 13 19:55:52 kevinidea systemd[1115]: Started Virtual filesystem metadata service.
Nov 13 19:55:52 kevinidea .gsd-media-keys[1441]: <font color="#D7D75F">**Failed to grab accelerator for keybinding settings:playback-repeat**</font>
Nov 13 19:55:52 kevinidea .gsd-media-keys[1441]: <font color="#D7D75F">**Failed to grab accelerator for keybinding settings:rfkill**</font>
Nov 13 19:55:52 kevinidea .gsd-media-keys[1441]: <font color="#D7D75F">**Failed to grab accelerator for keybinding settings:hibernate**</font>
Nov 13 19:55:52 kevinidea .gsd-media-keys[1441]: <font color="#D7D75F">**Failed to grab accelerator for keybinding settings:playback-random**</font>
Nov 13 19:55:52 kevinidea .gnome-shell-wr[1179]: **Failed to launch ibus-daemon: Failed to execute child process “ibus-daemon” (No such file or directory)**
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> session X11 services.
Nov 13 19:55:52 kevinidea systemd[1115]: Starting <font color="#404552">GNOME</font> XSettings service...
Nov 13 19:55:52 kevinidea gnome-shell[1718]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Nov 13 19:55:52 kevinidea gnome-shell[1718]: &gt; Warning:          Unsupported maximum keycode 569, clipping.
Nov 13 19:55:52 kevinidea gnome-shell[1718]: &gt;                   X11 cannot support keycodes above 255.
Nov 13 19:55:52 kevinidea gnome-shell[1718]: &gt; Warning:          Unsupported high keycode 372 for name &lt;I372&gt; ignored
Nov 13 19:55:52 kevinidea gnome-shell[1718]: &gt;                   X11 cannot support keycodes above 255.
Nov 13 19:55:52 kevinidea gnome-shell[1718]: &gt;                   This warning only shows for the first high keycode.
Nov 13 19:55:52 kevinidea gnome-shell[1718]: Errors from xkbcomp are not fatal to the X server
Nov 13 19:55:52 kevinidea mono[1522]: <font color="#D7D75F">**g_application_get_is_remote: assertion &apos;application-&gt;priv-&gt;is_registered&apos; failed**</font>
Nov 13 19:55:52 kevinidea .colord-wrapped[1688]: <font color="#D7D75F">**failed to get session [pid 1436]: No data available**</font>
Nov 13 19:55:52 kevinidea .colord-wrapped[1688]: <font color="#D7D75F">**failed to get session [pid 1436]: No data available**</font>
Nov 13 19:55:52 kevinidea .colord-wrapped[1688]: <font color="#D7D75F">**failed to get session [pid 1436]: No data available**</font>
Nov 13 19:55:52 kevinidea systemd[1115]: Started <font color="#404552">GNOME</font> XSettings service.
Nov 13 19:55:52 kevinidea systemd[1115]: Reached target <font color="#404552">GNOME</font> session X11 services.
Nov 13 19:55:52 kevinidea avahi-daemon[937]: Registering new address record for 2002:95f8:b674:1:3c24:57d9:937c:6e43 on enp0s20u1u3.*.
Nov 13 19:55:52 kevinidea gnome-shell[1239]: WARNING: Kernel has no file descriptor comparison support: Function not implemented
Nov 13 19:55:52 kevinidea .gnome-shell-wr[1179]: <font color="#404552">**GNOME**</font>** Shell started at Fri Nov 13 2020 19:55:51 GMT-0500 (EST)**
Nov 13 19:55:52 kevinidea .gnome-shell-wr[1179]: **Registering session with GDM**
Nov 13 19:55:52 kevinidea dbus-daemon[1122]: [session uid=1000 pid=1122] Successfully activated service &apos;org.gnome.Shell.Screencast&apos;
Nov 13 19:55:53 kevinidea gdm-autologin][1110]: pam_unix(gdm-autologin:session): session closed for user kevincox
Nov 13 19:55:53 kevinidea systemd[1115]: Stopped target <font color="#404552">GNOME</font> Wayland Session (session: gnome).
Nov 13 19:55:53 kevinidea systemd[1115]: Stopped target <font color="#404552">GNOME</font> Session.
Nov 13 19:55:53 kevinidea systemd[1115]: Stopped target <font color="#404552">GNOME</font> session X11 services.
Nov 13 19:55:53 kevinidea systemd[1115]: Stopped target <font color="#404552">GNOME</font> Session (session: gnome).
</pre>
