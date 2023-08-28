From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 28 Aug 2023 14:32:57 +0000
Message-ID: <247766.c1695809990@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1695809990
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, and nixosTests.gnome{,-xorg} fails for me, ~~for some reasons I cannot access https://gitlab.freedesktop.org/ right now~~ :confused:
```
machine # [   17.390409] xsession[1000]: libEGL warning: MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   17.393180] gnome-session-c[1000]: eglInitialize() failed
```
```
machine: Guest shell says: b'Spawning backdoor root shell...\n'
machine: connected to guest root shell
machine: (connecting took 6.83 seconds)
machine # [    6.232374] logrotate[646]: Allocating hash table for state file, size 64 entries
(finished: waiting for the VM to finish booting, in 6.98 seconds)
machine # [    6.241248] logrotate[646]: Handling 2 logs
machine # [    6.241827] logrotate[646]: rotating pattern: "/var/log/btmp"  monthly (1 rotations)
machine # [    6.255792] logrotate[646]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    6.269514] logrotate[646]: considering log /var/log/btmp
machine # [    6.275714] logrotate[646]: Creating new state
machine # [    6.282681] logrotate[646]:   Now: 2023-08-28 14:28
machine # [    6.292526] logrotate[646]:   Last rotated at 2023-08-28 14:00
machine # [    6.301895] logrotate[646]:   log does not need rotating (log has already been rotated)
machine # [    6.310883] logrotate[646]: rotating pattern: "/var/log/wtmp"  monthly (1 rotations)
machine # [    6.315377] logrotate[646]: empty log files are not rotated, only log files >= 1048576 bytes are rotated, old logs are removed
machine # [    6.327565] logrotate[646]: considering log /var/log/wtmp
machine # [    6.338375] logrotate[646]: Creating new state
machine # [    6.338994] logrotate[646]:   Now: 2023-08-28 14:28
machine # [    6.350888] logrotate[646]:   Last rotated at 2023-08-28 14:00
machine # [    6.361914] logrotate[646]:   log does not need rotating (log has already been rotated)
machine # [    6.371412] systemd[1]: Starting Kernel Auditing...
machine # [    6.390094] 3wrqfnkbc9myfffpbqzcwsz5970ggi9h-audit-disable[645]: No rules
machine # [    6.400565] avahi-daemon[643]: Found user 'avahi' (UID 999) and group 'avahi' (GID 999).
machine # [    6.417775] systemd[1]: Starting Avahi mDNS/DNS-SD Stack...
machine # [    6.439201] avahi-daemon[643]: Successfully dropped root privileges.
machine # [    6.454564] systemd[1]: Started backdoor.service.
machine # [    6.466679] nsncd[652]: Aug 28 14:28:48.985 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    6.480966] avahi-daemon[643]: avahi-daemon 0.8 starting up.
machine # [    6.490435] systemd[1]: Starting Logrotate configuration check...
machine # [    6.503782] avahi-daemon[643]: WARNING: No NSS support for mDNS detected, consider installing nss-mdns!
machine # [    6.515671] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    6.529522] systemd[1]: Started Reset console on configuration changes.
machine # [    6.547659] systemd[1]: Starting resolvconf update...
machine # [    6.558891] dbus-daemon[674]: dbus[674]: Unknown username "pulse" in message bus configuration file
machine # [    6.566274] dbus-daemon[674]: dbus[674]: Unknown group "netdev" in message bus configuration file
machine # [    6.580230] dbus-daemon[674]: dbus[674]: Unknown username "nm-openconnect" in message bus configuration file
machine # [    6.590820] systemd[1]: Starting Virtual Machine and Container Registration Service...
machine # [    6.605812] dbus-daemon[674]: dbus[674]: Unknown username "systemd-timesync" in message bus configuration file
machine # [    6.615219] dbus-daemon[674]: dbus[674]: Unknown username "nm-openconnect" in message bus configuration file
machine # [    6.623114] dbus-daemon[674]: dbus[674]: Unknown group "netdev" in message bus configuration file
machine # [    6.634166] systemd[1]: Finished Store Sound Card State.
machine # [    6.640583] systemd[1]: Finished Kernel Auditing.
machine # [    6.645433] systemd[1]: Finished Logrotate configuration check.
machine # [    6.650698] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    6.656155] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    6.663501] systemd[1]: Reached target User and Group Name Lookups.
machine # [    6.673397] systemd[1]: Starting Accounts Service...
machine # [    6.678349] systemd[1]: Starting D-Bus System Message Bus...
machine # [    6.686453] systemd[1]: Starting User Login Management...
machine # [    6.692986] systemd-logind[678]: New seat seat0.
machine # [    6.698371] systemd-logind[678]: Watching system buttons on /dev/input/event2 (Power Button)
machine # [    6.707587] systemd-logind[678]: Watching system buttons on /dev/input/event3 (QEMU Virtio Keyboard)
machine # [    6.716189] systemd-logind[678]: Watching system buttons on /dev/input/event0 (AT Translated Set 2 keyboard)
machine # [    6.727120] systemd[1]: Started User Login Management.
machine # [    6.736912] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    6.749857] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    6.754373] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    6.767766] systemd[1]: Stopping User and Group Name Lookups...
machine # [    6.780517] dbus-daemon[674]: [system] Successfully activated service 'org.freedesktop.systemd1'
machine # [    6.789799] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    6.799771] avahi-daemon[643]: No service file found in /etc/avahi/services.
machine # [    6.813270] nsncd[717]: Aug 28 14:28:49.487 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    6.822881] systemd[1]: nscd.service: Deactivated successfully.
machine # [    6.838589] avahi-daemon[643]: Joining mDNS multicast group on interface lo.IPv6 with address ::1.
machine # [    6.856135] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    6.862718] avahi-daemon[643]: New relevant interface lo.IPv6 for mDNS.
machine # [    6.866528] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    6.869090] avahi-daemon[643]: Joining mDNS multicast group on interface lo.IPv4 with address 127.0.0.1.
machine # [    6.889269] systemd[1]: Started D-Bus System Message Bus.
machine # [    6.894272] avahi-daemon[643]: New relevant interface lo.IPv4 for mDNS.
machine # [    6.900701] systemd[1]: Started Virtual Machine and Container Registration Service.
machine # [    6.914472] avahi-daemon[643]: Network interface enumeration completed.
machine # [    6.919320] network-addresses-eth1-start[735]: adding address 192.168.1.1/24... done
machine # [    6.925458] systemd[1]: Finished resolvconf update.
machine # [    6.931411] avahi-daemon[643]: Server startup complete. Host name is machine.local. Local service cookie is 2742319616.
machine # [    6.954653] systemd[1]: Reached target Preparation for Network.
machine # [    6.999931] avahi-daemon[643]: Got SIGHUP, reloading.
machine # [    7.010078] systemd[1]: Reached target All Network Interfaces (deprecated).
machine # [    7.026210] avahi-daemon[643]: No service file found in /etc/avahi/services.
machine # [    7.032582] systemd[1]: Starting Network Manager...
machine # [    7.043066] dbus-daemon[674]: [system] Activating via systemd: service name='org.freedesktop.PolicyKit1' unit='polkit.service' requested by ':1.6' (uid=0 pid=671 comm="/nix/store/zdslcn9wxhfgjzq04bjz3ifxi4xb2vkz-accoun" label="kernel")
machine # [    7.073399] systemd[1]: Starting Address configuration of eth1...
machine # [    7.080579] avahi-daemon[643]: Joining mDNS multicast group on interface eth1.IPv4 with address 192.168.1.1.
machine # [    7.093294] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    7.099562] avahi-daemon[643]: New relevant interface eth1.IPv4 for mDNS.
machine # [    7.113370] systemd[1]: Started Avahi mDNS/DNS-SD Stack.
machine # [    7.119637] polkitd[739]: Started polkitd version 122
machine # [    7.122171] systemd[1]: Started Network Manager Script Dispatcher Service.
machine # [    7.125459] polkitd[739]: Loading rules from directory /etc/polkit-1/rules.d
machine # [    7.128234] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.132407] polkitd[739]: Loading rules from directory /run/current-system/sw/share/polkit-1/rules.d
machine # [    7.136634] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.141743] dbus-daemon[674]: [system] Activating via systemd: service name='org.freedesktop.hostname1' unit='dbus-org.freedesktop.hostname1.service' requested by ':1.7' (uid=0 pid=722 comm="/nix/store/2sh63w8ws7ysla7zm75w8qjxxfjmw5cs-networ" label="kernel")
machine # [    7.151581] systemd[1]: Starting Authorization Manager...
machine # [    7.153507] polkitd[739]: Finished loading, compiling and executing 8 rules
machine # [    7.156784] systemd[1]: Finished Address configuration of eth1.
machine # [    7.167350] dbus-daemon[674]: [system] Successfully activated service 'org.freedesktop.PolicyKit1'
machine # [    7.170273] systemd[1]: Starting Networking Setup...
machine # [    7.172206] polkitd[739]: Acquired the name org.freedesktop.PolicyKit1 on the system bus
machine # [    7.175285] systemd[1]: Started Network Manager.
machine # [    7.182388] accounts-daemon[671]: started daemon version 23.13.9
machine # [    7.187296] systemd[1]: Starting Network Manager Wait Online...
machine # [    7.190280] systemd[1]: Starting Hostname Service...
machine # [    7.193259] systemd[1]: Started Authorization Manager.
machine # [    7.196431] systemd[1]: Started Accounts Service.
machine # [    7.264828] dbus-daemon[674]: [system] Successfully activated service 'org.freedesktop.hostname1'
machine # [    7.268790] systemd[1]: Started Hostname Service.
machine # [    7.312389] systemd[1]: Finished Networking Setup.
machine # [    7.324425] systemd[1]: Starting Extra networking commands....
machine # [    7.355478] systemd[1]: Finished Extra networking commands..
machine # [    7.359534] systemd[1]: Reached target Network.
machine # [    7.367407] systemd[1]: Listening on Load/Save RF Kill Switch Status /dev/rfkill Watch.
machine # [    7.419126] systemd[1]: Starting Permit User Sessions...
machine # [    7.432411] systemd[1]: Finished Permit User Sessions.
machine # [    7.450822] systemd[1]: Starting Display Manager...
machine # [    7.474671] systemd[1]: Started Getty on tty1.
machine # [    7.477519] systemd[1]: Reached target Login Prompts.
machine # [    7.785143] NET: Registered PF_PACKET protocol family
machine # [    7.691624] dbus-daemon[674]: [system] Activating via systemd: service name='org.freedesktop.resolve1' unit='dbus-org.freedesktop.resolve1.service' requested by ':1.7' (uid=0 pid=722 comm="/nix/store/2sh63w8ws7ysla7zm75w8qjxxfjmw5cs-networ" label="kernel")
machine # [    7.695987] dbus-daemon[674]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.resolve1.service': Unit dbus-org.freedesktop.resolve1.service not found.
machine # [    7.910053] systemd[1]: Stopped target Host and Network Name Lookups.
machine # [    7.912255] systemd[1]: Stopping Host and Network Name Lookups...
machine # [    7.915207] systemd[1]: Stopped target User and Group Name Lookups.
machine # [    7.917828] systemd[1]: Stopping User and Group Name Lookups...
machine # [    7.923422] systemd[1]: Stopping Name Service Cache Daemon (nsncd)...
machine # [    7.931744] systemd[1]: nscd.service: Deactivated successfully.
machine # [    7.938408] systemd[1]: Stopped Name Service Cache Daemon (nsncd).
machine # [    7.955262] avahi-daemon[643]: Got SIGHUP, reloading.
machine # [    7.960783] systemd[1]: Starting Name Service Cache Daemon (nsncd)...
machine # [    7.967103] avahi-daemon[643]: No service file found in /etc/avahi/services.
machine # [    7.990978] systemd[1]: Started Name Service Cache Daemon (nsncd).
machine # [    7.991964] systemd[1]: Reached target Host and Network Name Lookups.
machine # [    7.995030] systemd[1]: Reached target User and Group Name Lookups.
machine # [    7.999083] avahi-daemon[643]: Joining mDNS multicast group on interface eth0.IPv4 with address 10.0.2.15.
machine # [    8.007257] avahi-daemon[643]: New relevant interface eth0.IPv4 for mDNS.
machine # [    8.015676] nsncd[863]: Aug 28 14:28:50.715 INFO started, handoff_timeout: 3s, worker_count: 8, path: "/var/run/nscd/socket"
machine # [    8.023741] avahi-daemon[643]: Joining mDNS multicast group on interface eth0.IPv6 with address fe80::c95f:9e57:c93d:8.
machine # [    8.034769] avahi-daemon[643]: New relevant interface eth0.IPv6 for mDNS.
machine # [    8.061453] systemd[1]: Finished Network Manager Wait Online.
machine # [    8.062333] systemd[1]: Reached target Network is Online.
machine # [    8.064405] systemd[1]: Reached target Multi-User System.
machine # [    8.261825] avahi-daemon[643]: Joining mDNS multicast group on interface eth1.IPv6 with address fe80::5054:ff:fe12:101.
machine # [    8.263526] avahi-daemon[643]: New relevant interface eth1.IPv6 for mDNS.
machine # [    8.479156] gdm[888]: Gdm: Enabling debugging
machine # [    8.479938] gdm[888]: Gdm: Changing user:group to gdm:gdm
machine # [    8.484492] gdm[888]: GLib-GIO: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
machine # [    8.492177] systemd[1]: Started Display Manager.
machine # [    8.492896] systemd[1]: Reached target Graphical Interface.
machine # [    8.495402] systemd[1]: Startup finished in 3.008s (kernel) + 5.482s (userspace) = 8.490s.
machine # [    8.506339] gdm[888]: Gdm: Successfully connected to D-Bus
machine # [    8.507813] gdm[888]: Gdm: GdmManager: GDM starting to manage displays
machine # [    8.518480] gdm[888]: Gdm: GdmLocalDisplayFactory: enumerating seats from logind
machine # [    8.520144] gdm[888]: Gdm: GdmLocalDisplayFactory: display for seat seat0 requested
machine # [    8.521428] gdm[888]: Gdm: GdmLocalDisplayFactory: Checking if udev has settled enough to support graphics.
machine # [    8.525949] gdm[888]: Gdm: GdmLocalDisplayFactory: Found primary PCI graphics adapter, proceeding.
machine # [    8.527523] gdm[888]: Gdm: GdmLocalDisplayFactory: udev has settled enough for graphics.
machine # [    8.528870] gdm[888]: Gdm: GdmLocalDisplayFactory: System supports graphics
machine # [    8.530541] gdm[888]: Gdm: GdmLocalDisplayFactory: Getting session type (prefers wayland, falling back: no)
machine # [    8.533670] gdm[888]: Gdm: GdmLocalDisplayFactory: New displays on seat0 will use wayland
machine # [    8.538582] gdm[888]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
machine # [    8.539792] gdm[888]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
machine # [    8.541117] gdm[888]: Gdm: GdmDisplay: id: (null)
machine # [    8.542076] gdm[888]: Gdm: GdmDisplay: seat id: (null)
machine # [    8.544344] gdm[888]: Gdm: GdmDisplay: session class: greeter
machine # [    8.550577] gdm[888]: Gdm: GdmDisplay: initial: no
machine # [    8.554364] gdm[888]: Gdm: GdmDisplay: allow timed login: yes
machine # [    8.555354] gdm[888]: Gdm: GdmDisplay: local: yes
machine # [    8.556194] gdm[888]: Gdm: GdmDisplay: supported session types: (null)
machine # [    8.557436] gdm[888]: Gdm: GdmDisplay: session type: wayland
machine # [    8.559124] gdm[888]: Gdm: GdmDisplay: supported session types: wayland:x11
machine # [    8.560341] gdm[888]: Gdm: GdmDisplay: seat id: seat0
machine # [    8.561566] gdm[888]: Gdm: GdmDisplay: initial: yes
machine # [    8.562820] gdm[888]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/29043664 to store
machine # [    8.564498] gdm[888]: Gdm: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/29043664
machine # [    8.565775] gdm[888]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/29043664
machine # [    8.567089] gdm[888]: Gdm: GdmDisplay: Checking kernel command buffer console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/nl8fj3q3lhfz9jqmyc8npvc6liqm7vv6-nixos-system-machine-23.11pre-git/init regInfo=/nix/store/wrcn574g9jdm7279sfmzrq267lrlh61d-closure-info/registration console=ttyS0
machine # [    8.570330] gdm[888]: Gdm: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
machine # [    8.571769] gdm[888]: Gdm: doing initial setup? no
machine # [    8.572694] gdm[888]: Gdm: GdmDisplay: prepare display
machine # [    8.573834] gdm[888]: Gdm: GdmDisplay: Got automatic login details for display: 1 alice
machine # [    8.575457] gdm[888]: accountsservice: ActUserManager: trying to track new user with username alice
machine # [    8.578387] gdm[888]: accountsservice: ActUserManager: finding user 'alice' state 1
machine # [    8.580963] gdm[888]: accountsservice: ActUserManager: waiting for user manager to load before finding user 'alice'
machine # [    8.583149] gdm[888]: Gdm: GdmLocalDisplayFactory: display status changed: 1
machine # [    8.585444] gdm[888]: Gdm: GdmLocalDisplayFactory: received VT change event
machine # [    8.586841] gdm[888]: Gdm: GdmLocalDisplayFactory: VT is 1 at startup
machine # [    8.588066] gdm[888]: accountsservice: Finding a graphical session for user 0
machine # [    8.589188] gdm[888]: accountsservice: Failed to identify the current session
machine # [    8.590279] gdm[888]: accountsservice: ActUserManager: seat unloaded, so trying to set loaded property
machine # [    8.591704] gdm[888]: accountsservice: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
machine # [    8.593207] gdm[888]: accountsservice: ActUserManager: user manager now loaded, proceeding with fetch user request for user 'alice'
machine # [    8.594704] gdm[888]: accountsservice: ActUserManager: finding user 'alice' state 2
machine # [    8.595922] gdm[888]: accountsservice: ActUserManager: Looking for user 'alice' in accounts service
machine # [    8.597282] gdm[888]: accountsservice: ActUserManager: already loaded, so not setting loaded property
machine # [    8.598483] gdm[888]: accountsservice: ActUserManager: Found object path of user 'alice': /org/freedesktop/Accounts/User1000
machine # [    8.600043] gdm[888]: accountsservice: ActUserManager: finding user 'alice' state 3
machine # [    8.601243] gdm[888]: accountsservice: ActUserManager: user 'alice' fetched
machine # [    8.602416] gdm[888]: accountsservice: ActUserManager: user alice is now loaded
machine # [    8.603594] gdm[888]: accountsservice: ActUserManager: user alice was not yet known, adding it
machine # [    8.604938] gdm[888]: accountsservice: ActUserManager: tracking user 'alice'
machine # [    8.606336] gdm[888]: accountsservice: ActUserManager: not yet loaded, so not emitting user-added signal
machine # [    8.608116] gdm[888]: accountsservice: ActUserManager: no pending users, trying to set loaded property
machine # [    8.609515] gdm[888]: accountsservice: ActUserManager: already loaded, so not setting loaded property
machine # [    8.611186] gdm[888]: GdmDBusUtils: Registered DBus error domain 'gdm-session-worker-error-quark'
machine # [    8.614685] gdm[888]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
machine # [    8.619391] gdm[888]: Gdm: GdmSession: Creating D-Bus server for worker for session
machine # [    8.620579] gdm[888]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/tmp/dbus-1OJutpJV
machine # [    8.621815] gdm[888]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x1bf9a30)
machine # [    8.623245] gdm[888]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/tmp/dbus-xKNoKHnW
machine # [    8.624802] gdm[888]: Gdm: GdmSession: Setting display device: (null)
machine # [    8.625750] gdm[888]: Gdm: GdmSession: Created user session for user 0 on display /org/gnome/DisplayManager/Displays/29043664 (seat seat0)
machine # [    8.627422] gdm[888]: Gdm: GdmManager: Starting automatic login conversation
machine # [    8.628566] gdm[888]: Gdm: GdmSession: starting conversation gdm-autologin for session (0x1bf9a30)
machine # [    8.629787] gdm[888]: Gdm: GdmSessionWorkerJob: Starting worker...
machine # [    8.630829] gdm[888]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-autologin] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-session-worker
machine # [    8.635783] gdm[888]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 893
machine # [    8.637067] gdm[888]: accountsservice: ActUserManager: finished handling request for user 'alice'
machine # [    8.638430] gdm[888]: accountsservice: ActUserManager: unrefing manager owned by fetch user request
machine # [    8.640102] gdm[888]: accountsservice: ActUserManager: sending user-changed signal for user alice
machine # [    8.641450] gdm[888]: accountsservice: ActUserManager: sent user-changed signal for user alice
machine # [    8.642877] gdm[888]: accountsservice: ActUserManager: updating user alice
machine # [    8.650106] gdm-autologin][893]: Gdm: Enabling debugging
machine # [    8.653937] gdm-autologin][893]: Gdm: GdmSessionWorker: connecting to address: unix:path=/tmp/dbus-1OJutpJV
machine # [    8.656676] gdm[888]: GdmDBusServer: new connection 0x7f9f50000b70
machine # [    8.657592] gdm[888]: Gdm: GdmSession: Handling new connection from worker
machine # [    8.658702] gdm[888]: Gdm: GdmSession: Authenticating new connection
machine # [    8.659972] gdm[888]: Gdm: GdmSession: worker connection is 0x7f9f50000b70
machine # [    8.661365] gdm[888]: Gdm: GdmSession: Emitting conversation-started signal
machine # [    8.662348] gdm[888]: Gdm: GdmManager: session conversation started for service gdm-autologin on session
machine # [    8.663555] gdm[888]: Gdm: GdmDisplay: Got automatic login details for display: 1 alice
machine # [    8.664859] gdm[888]: Gdm: GdmManager: begin auto login for user 'alice'
machine # [    8.665941] gdm[888]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
machine # [    8.667079] gdm[888]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: yes
machine # [    8.668652] gdm[888]: Gdm: GdmSession: setting session to type 'wayland'
machine # [    8.669789] gdm[888]: Gdm: GdmSession: Set up service gdm-autologin for username alice on session (0x1bf9a30)
machine # [    8.671285] gdm[888]: Gdm: GdmSession: selecting user 'alice' for session '(null)' (0x1bf9a30)
machine # [    8.672921] gdm[888]: Gdm: GdmSession: Beginning initialization
machine # [    8.673880] gdm[888]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
machine # [    8.675042] gdm-autologin][893]: GLib-GIO: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
machine # [    8.676960] gdm[888]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: yes
machine # [    8.678234] gdm[888]: Gdm: GdmSession: Conversation started
machine # [    8.679653] gdm-autologin][893]: accountsservice: ActUserManager: trying to track new user with username alice
machine # [    8.681374] gdm-autologin][893]: accountsservice: ActUserManager: finding user 'alice' state 1
machine # [    8.682956] gdm-autologin][893]: accountsservice: ActUserManager: waiting for user manager to load before finding user 'alice'
machine # [    8.684671] gdm-autologin][893]: accountsservice: Finding a graphical session for user 0
machine # [    8.686241] gdm-autologin][893]: accountsservice: Failed to identify the current session
machine # [    8.687344] gdm-autologin][893]: accountsservice: ActUserManager: seat unloaded, so trying to set loaded property
machine # [    8.688693] gdm-autologin][893]: accountsservice: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
machine # [    8.690235] gdm-autologin][893]: accountsservice: ActUserManager: user manager now loaded, proceeding with fetch user request for user 'alice'
machine # [    8.692096] gdm-autologin][893]: accountsservice: ActUserManager: finding user 'alice' state 2
machine # [    8.693304] gdm-autologin][893]: accountsservice: ActUserManager: Looking for user 'alice' in accounts service
machine # [    8.694691] gdm-autologin][893]: accountsservice: ActUserManager: already loaded, so not setting loaded property
machine # [    8.696378] gdm-autologin][893]: accountsservice: ActUserManager: Found object path of user 'alice': /org/freedesktop/Accounts/User1000
machine # [    8.698413] gdm-autologin][893]: accountsservice: ActUserManager: finding user 'alice' state 3
machine # [    8.699875] gdm-autologin][893]: accountsservice: ActUserManager: user 'alice' fetched
machine # [    8.701322] gdm-autologin][893]: accountsservice: ActUserManager: user alice is now loaded
machine # [    8.702496] gdm-autologin][893]: accountsservice: ActUserManager: user alice was not yet known, adding it
machine # [    8.704112] gdm-autologin][893]: accountsservice: ActUserManager: tracking user 'alice'
machine # [    8.705560] gdm-autologin][893]: accountsservice: ActUserManager: not yet loaded, so not emitting user-added signal
machine # [    8.706995] gdm-autologin][893]: accountsservice: ActUserManager: no pending users, trying to set loaded property
machine # [    8.708343] gdm-autologin][893]: accountsservice: ActUserManager: already loaded, so not setting loaded property
machine # [    8.709952] gdm-autologin][893]: Gdm: GdmSessionSettings: saved session is gnome-xorg (type x11)
machine # [    8.711359] gdm-autologin][893]: Gdm: GdmSessionWorker: Saved session type is x11
machine # [    8.712769] gdm-autologin][893]: Gdm: GdmSessionWorker: Saved session is gnome-xorg
machine # [    8.714500] gdm-autologin][893]: Gdm: GdmSessionSettings: saved language is
machine # [    8.715875] gdm-autologin][893]: Gdm: GdmSessionWorker: queuing setup for user: alice (null)
machine # [    8.717159] gdm-autologin][893]: accountsservice: ActUserManager: finished handling request for user 'alice'
machine # [    8.718631] gdm-autologin][893]: accountsservice: ActUserManager: unrefing manager owned by fetch user request
machine # [    8.720222] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
machine # [    8.721618] gdm-autologin][893]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-autologin username=alice seat=seat0
machine # [    8.723223] gdm[888]: Gdm: GdmSession: getting session command for file 'gnome-xorg.desktop'
machine # [    8.725177] gdm[888]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
machine # [    8.726390] gdm[888]: Gdm: GdmSession: setting session to type 'x11'
machine # [    8.733506] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
machine # [    8.735637] gdm-autologin][893]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
machine # [    8.739064] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
machine # [    8.740950] gdm-autologin][893]: Gdm: GdmSessionWorker: authenticating user alice
machine # [    8.745275] gdm-autologin][893]: Gdm: GdmSessionWorker: state AUTHENTICATED
machine # [    8.746370] gdm-autologin][893]: Gdm: GdmSessionWorker: trying to get updated username
machine # [    8.751346] gdm-autologin][893]: Gdm: GdmSessionWorker: username is 'alice'
machine # [    8.755502] gdm-autologin][893]: Gdm: GdmSessionWorker: old-username='alice' new-username='alice'
machine # [    8.760319] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
machine # [    8.761552] gdm-autologin][893]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
machine # [    8.764585] gdm-autologin][893]: Gdm: GdmSessionWorker: state AUTHORIZED
machine # [    8.769918] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
machine # [    8.773287] gdm-autologin][893]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/kxsmxh99dvjd03lj4zz7s9lwd79rkndz-xserver.conf -xkbdir /nix/store/5ckj2icmzfpm6kz12fjvw659mz7s3ql7-xkeyboard-config-2.39/etc/X11/xkb -logfile /dev/null -nolisten tcp
machine # [    8.776817] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/kxsmxh99dvjd03lj4zz7s9lwd79rkndz-xserver.conf -xkbdir /nix/store/5ckj2icmzfpm6kz12fjvw659mz7s3ql7-xkeyboard-config-2.39/etc/X11/xkb -logfile /dev/null -nolisten tcp'
machine # [    8.780274] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=alice'
machine # [    8.781673] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=alice'
machine # [    8.782940] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=alice'
machine # [    8.784608] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/home/alice'
machine # [    8.787469] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/home/alice'
machine # [    8.788920] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/bash'
machine # [    8.790532] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
machine # [    8.794950] gdm-autologin][893]: Gdm: GdmSessionWorker: state ACCREDITED
machine # [    8.806700] gdm[888]: Gdm: GdmSession: type x11, program? no, seat seat0
machine # [    8.811575] gdm-autologin][893]: Gdm: GdmSessionWorker: session display mode set to new-vt
machine # [    8.814556] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=x11'
machine # [    8.816903] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
machine # [    8.818818] gdm-autologin][893]: Gdm: GdmSessionWorker: saving account details for user alice
machine # [    8.820288] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
machine # [    8.822573] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=2'
machine # [    8.824607] gdm-autologin][893]: pam_unix(gdm-autologin:session): session opened for user alice(uid=1000) by (uid=0)
machine # [    8.850385] systemd-logind[678]: New session 1 of user alice.
machine # [    8.852571] systemd[1]: Created slice Slice /user/1000.
machine # [    8.869972] systemd[1]: Starting User Runtime Directory /run/user/1000...
machine # [    8.895135] systemd[1]: Finished User Runtime Directory /run/user/1000.
machine # [    8.905339] systemd[1]: Starting User Manager for UID 1000...
machine # [    8.915309] (systemd)[905]: pam_unix(systemd-user:session): session opened for user alice(uid=1000) by (uid=0)
machine # [    9.041299] memfd_create() without MFD_EXEC nor MFD_NOEXEC_SEAL, pid=905 'systemd'
machine # [    9.398335] systemd[905]: Queued start job for default target Main User Target.
machine # [    9.405394] systemd[905]: Created slice User Application Slice.
machine # [    9.407368] systemd[905]: Created slice User Core Session Slice.
machine # [    9.409061] systemd[905]: Reached target Paths.
machine # [    9.409909] systemd[905]: Reached target Timers.
machine # [    9.415158] systemd[905]: Starting D-Bus User Message Bus Socket...
machine # [    9.421995] systemd[905]: Listening on PipeWire Multimedia System Socket.
machine # [    9.426752] systemd[905]: Listening on Sound System.
machine # [    9.477975] systemd[905]: Listening on D-Bus User Message Bus Socket.
machine # [    9.479174] systemd[905]: Reached target Sockets.
machine # [    9.479941] systemd[905]: Reached target Basic System.
machine # [    9.496124] systemd[1]: Started User Manager for UID 1000.
machine # [    9.496964] systemd[1]: Started Session 1 of User alice.
machine # [    9.508439] systemd[905]: Starting D-Bus User Message Bus...
machine # [    9.515235] systemd[905]: Starting Run user-specific NixOS activation...
machine # [    9.517822] systemd[905]: Finished Run user-specific NixOS activation.
machine # [    9.571046] gdm-autologin][893]: gkr-pam: gnome-keyring-daemon started properly
machine # [    9.572456] gdm-autologin][893]: Gdm: GdmSessionWorker: state SESSION_OPENED
machine # [    9.574362] gdm[888]: Gdm: GdmSession: Emitting 'session-opened' signal
machine # [    9.575610] gdm[888]: Gdm: GdmManager: start or jump to session
machine # [    9.578438] gdm[888]: Gdm: GdmSession: Ignoring session (null) as requested
machine # [    9.580103] gdm[888]: Gdm: GdmManager: no matching sessions found
machine # [    9.581789] gdm[888]: Gdm: GdmManager: migrated: 0
machine # [    9.583445] gdm[888]: Gdm: GdmSession: type x11, program? no, seat seat0
machine # [    9.608916] gdm[888]: Gdm: GdmManager: session has its display server, reusing our server for another login screen
machine # [    9.612250] gdm[888]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
machine # [    9.614715] gdm[888]: Gdm: GdmSession: Creating D-Bus server for worker for session
machine # [    9.616741] gdm[888]: Gdm: GdmSession: D-Bus server for workers listening on unix:path=/tmp/dbus-vhQRDJye
machine # [    9.618226] gdm[888]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x1c0eb80)
machine # [    9.619984] gdm[888]: Gdm: GdmSession: D-Bus server for greeters listening on unix:path=/tmp/dbus-yEY5Mvxt
machine # [    9.623151] gdm[888]: Gdm: GdmSession: Setting display device: (null)
machine # [    9.624957] gdm[888]: Gdm: GdmSession: Created user session for user 0 on display /org/gnome/DisplayManager/Displays/29043664 (seat seat0)
machine # [    9.627142] gdm[888]: Gdm: GdmDisplay: id: (null)
machine # [    9.628261] gdm[888]: Gdm: GdmDisplay: seat id: (null)
machine # [    9.630868] gdm[888]: Gdm: GdmDisplay: session class: greeter
machine # [    9.632157] gdm[888]: Gdm: GdmDisplay: initial: no
machine # [    9.634264] gdm[888]: Gdm: GdmDisplay: allow timed login: yes
machine # [    9.638310] gdm[888]: Gdm: GdmDisplay: local: yes
machine # [    9.640566] gdm[888]: Gdm: GdmDisplay: supported session types: (null)
machine # [    9.643322] gdm[888]: Gdm: GdmDisplay: session class: user
machine # [    9.644504] gdm[888]: Gdm: GdmDisplay: seat id: seat0
machine # [    9.645577] gdm[888]: Gdm: GdmDisplay: session id: 1
machine # [    9.646725] gdm[888]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/29426608 to store
machine # [    9.648322] gdm[888]: Gdm: GdmDisplayStore: Unreffing display: 0x1bb2bd0
machine # [    9.649839] gdm[888]: Gdm: GdmDisplay: Disposing display
machine # [    9.651362] gdm[888]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/29043664
machine # [    9.653115] gdm[888]: Gdm: GdmSession: Disposing session
machine # [    9.654261] gdm[888]: Gdm: GdmSession: Closing session
machine # [    9.655532] gdm[888]: Gdm: GdmSession: Stopping all conversations
machine # [    9.656759] gdm[888]: Gdm: GdmSession: Stopping all conversations except for gdm-autologin
machine # [    9.658412] gdm[888]: Gdm: GdmSession: type x11, program? no, seat seat0
machine # [    9.660086] gdm[888]: Gdm: GdmSession: 'gnome-xorg.desktop' registers self
machine # [    9.661401] gdm[888]: Gdm: GdmSession: getting session command for file 'gnome-xorg.desktop'
machine # [    9.662725] gdm[888]: Gdm: GdmSession: checking if file 'gnome-xorg.desktop' is wayland session: no
machine # [    9.664388] gdm[888]: Gdm: GdmSession: getting desktop names for file 'gnome-xorg.desktop'
machine # [    9.665988] gdm[888]: Gdm: GdmSession: type x11, program? no, seat seat0
machine # [    9.668127] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
machine # [    9.669704] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME'
machine # [    9.672906] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDMSESSION=gnome-xorg'
machine # [    9.675374] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
machine # [    9.677443] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DESKTOP_SESSION=gnome-xorg'
machine # [    9.679142] gdm-autologin][893]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_DESKTOP=gnome-xorg'
machine # [    9.680791] gdm-autologin][893]: Gdm: GdmSessionWorker: start program: /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session --run-script  "/nix/store/zfs74gjqbbn9yyrpgba1s07x0svzz8b5-gnome-session-44.0/bin/gnome-session"
machine # [    9.683502] gdm-autologin][893]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
machine # [    9.685438] gdm-autologin][893]: Gdm: GdmSessionWorker: opening user session with program '/nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session'
machine # [    9.687621] gdm-autologin][893]: Gdm: GdmSessionWorker: jumping to VT 2
machine # [    9.688810] gdm-autologin][893]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
machine # [    9.690324] gdm-autologin][893]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
machine # [    9.691497] gdm-autologin][893]: Gdm: Trying script /etc/gdm/PostLogin
machine # [    9.692654] gdm-autologin][893]: Gdm: script /etc/gdm/PostLogin not found; skipping
machine # [    9.693947] gdm-autologin][893]: Gdm: Trying script /etc/gdm/PostLogin/Default
machine # [    9.695606] gdm-autologin][893]: Gdm: script /etc/gdm/PostLogin/Default not found; skipping
machine # [    9.697474] gdm-autologin][893]: Gdm: no script found
machine # [    9.699343] gdm-autologin][893]: Gdm: Trying script /etc/gdm/PreSession
machine # [    9.700850] gdm-autologin][893]: Gdm: script /etc/gdm/PreSession not found; skipping
machine # [    9.702191] gdm-autologin][893]: Gdm: Trying script /etc/gdm/PreSession/Default
machine # [    9.704720] gdm-autologin][893]: Gdm: script /etc/gdm/PreSession/Default not found; skipping
machine # [    9.706471] gdm-autologin][893]: Gdm: no script found
machine # [    9.707693] gdm-autologin][893]: Gdm: GdmSessionWorker: session opened creating reply...
machine # [    9.709631] gdm-autologin][893]: Gdm: GdmSessionWorker: state SESSION_STARTED
machine # [    9.711231] gdm-autologin][893]: Gdm: GdmSession worker: watching pid 920
machine # [    9.712462] gdm[888]: Gdm: GdmLocalDisplayFactory: received VT change event
machine # [    9.713638] gdm[888]: Gdm: GdmLocalDisplayFactory: VT changed from 1 to 2
machine # [    9.714848] gdm[888]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
machine # [    9.716409] gdm[888]: Gdm: GdmSession: Emitting 'session-started' signal with pid '920'
machine # [    9.717809] gdm[888]: Gdm: GdmManager: session started 920
machine # [    9.719203] gdm[888]: Gdm: using ut_user alice
machine # [    9.720337] gdm[888]: Gdm: Writing login record
machine # [    9.721622] gdm[888]: Gdm: using ut_type USER_PROCESS
machine # [    9.722659] gdm[888]: Gdm: using ut_tv time 1693232932
machine # [    9.723815] gdm[888]: Gdm: using ut_pid 920
machine # [    9.724930] gdm[888]: Gdm: using ut_host login screen
machine # [    9.726867] gdm[888]: Gdm: using ut_line seat0
machine # [    9.728487] gdm[888]: Gdm: Writing wtmp session record to /var/log/wtmp
machine # [    9.730222] gdm[888]: Gdm: Adding or updating utmp record for login
machine # [    9.731865] gdm-autologin][920]: GLib-GIO: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
machine # [    9.735880] gdm-x-session[920]: Gdm: Enabling debugging
machine # [    9.739872] gdm-x-session[920]: Gdm: Preparing auth file for X server
machine # [    9.741678] gdm-x-session[920]: Gdm: Running X server
machine # [    9.744342] gdm-x-session[920]: Gdm: using GDM_X_SERVER_EXTRA_ARGS: -config /nix/store/kxsmxh99dvjd03lj4zz7s9lwd79rkndz-xserver.conf -xkbdir /nix/store/5ckj2icmzfpm6kz12fjvw659mz7s3ql7-xkeyboard-config-2.39/etc/X11/xkb -logfile /dev/null -nolisten tcp
machine # [    9.747839] gdm-x-session[920]: Gdm: adding: -config
machine # [    9.750231] gdm-x-session[920]: Gdm: adding: /nix/store/kxsmxh99dvjd03lj4zz7s9lwd79rkndz-xserver.conf
machine # [    9.752617] gdm-x-session[920]: Gdm: adding: -xkbdir
machine # [    9.757446] gdm-x-session[920]: Gdm: adding: /nix/store/5ckj2icmzfpm6kz12fjvw659mz7s3ql7-xkeyboard-config-2.39/etc/X11/xkb
machine # [    9.759580] gdm-x-session[920]: Gdm: adding: -logfile
machine # [    9.761329] gdm-x-session[920]: Gdm: adding: /dev/null
machine # [    9.770472] gdm-x-session[920]: Gdm: adding: -nolisten
machine # [    9.772195] gdm-x-session[920]: Gdm: adding: tcp
machine # [    9.790928] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: X.Org X Server 1.21.1.8
machine # [    9.792532] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: X Protocol Version 11, Revision 0
machine # [    9.794497] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: Current Operating System: Linux machine 6.4.11 #1-NixOS SMP PREEMPT_DYNAMIC Wed Aug 16 16:32:31 UTC 2023 x86_64
machine # [    9.797144] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: Kernel command line: console=ttyS0 panic=1 boot.panic_on_fail clock=acpi_pm loglevel=7 net.ifnames=0 init=/nix/store/nl8fj3q3lhfz9jqmyc8npvc6liqm7vv6-nixos-system-machine-23.11pre-git/init regInfo=/nix/store/wrcn574g9jdm7279sfmzrq267lrlh61d-closure-info/registration console=ttyS0
machine # [    9.801166] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:
machine # [    9.802627] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: Current version of pixman: 0.42.2
machine # [    9.805369] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Before reporting problems, check http://wiki.x.org
machine # [    9.807932] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       to make sure that you have the latest version.
machine # [    9.810654] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: Markers: (--) probed, (**) from config file, (==) default setting,
machine # [    9.812378] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       (++) from command line, (!!) notice, (II) informational,
machine # [    9.814669] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       (WW) warning, (EE) error, (NI) not implemented, (??) unknown.
machine # [    9.816816] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (++) Log file: "/dev/null", Time: Mon Aug 28 14:28:52 2023
machine # [    9.822081] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (++) Using config file: "/nix/store/kxsmxh99dvjd03lj4zz7s9lwd79rkndz-xserver.conf"
machine # [    9.824414] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Using config directory: "/etc/X11/xorg.conf.d"
machine # [    9.826936] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Using system config directory "/nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/share/X11/xorg.conf.d"
machine # [    9.831446] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) ServerLayout "Layout[all]"
machine # [    9.833409] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) |-->Screen "Screen-modesetting[0]" (0)
machine # [    9.836898] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) |   |-->Monitor "Monitor[0]"
machine # [    9.839277] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) |   |-->Device "Device-modesetting[0]"
machine # [    9.841306] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "DontZap" "on"
machine # [    9.843267] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "AllowMouseOpenFail" "on"
machine # [    9.844823] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Automatically adding devices
machine # [    9.846290] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Automatically enabling devices
machine # [    9.847864] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Automatically adding GPU devices
machine # [    9.849846] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Automatically binding GPU devices
machine # [    9.851352] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) Max clients allowed: 256, resource mask: 0x1fffff
machine # [    9.870471] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) FontPath set to:
machine # [    9.881674] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       /nix/store/94frla6wb6s1x2dk7ggzj4dzj62jn92f-font-cursor-misc-1.0.4/lib/X11/fonts/misc,
machine # [    9.884192] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       /nix/store/n84mpm0vik2mdx5drara1yipg410i4hf-font-misc-misc-1.1.3/lib/X11/fonts/misc,
machine # [    9.886642] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       /nix/store/kf282m5ab7ak49ida8nbgdnxwd9wcr8f-unifont-15.0.04/share/fonts,
machine # [    9.888702] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       /nix/store/1ld98fik12n3hbmwibdicd2klrmb5gb8-font-adobe-100dpi-1.0.4/lib/X11/fonts/100dpi,
machine # [    9.892946] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       /nix/store/g3s00mi9s69kcbszd7rw6mdhl21jh802-font-adobe-75dpi-1.0.4/lib/X11/fonts/75dpi
machine # [    9.897827] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) ModulePath set to "/nix/store/175awlccfc3b93pzsj5g5km90zd31s95-xf86-input-evdev-2.10.6/lib/xorg/modules/input,/nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules,/nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/drivers,/nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/extensions,/nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/input,/nix/store/3z2ygadkqp004kzkii7ir874sr411zhf-xf86-input-libinput-1.3.0/lib/xorg/modules/input"
machine # [    9.915712] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) The server relies on udev to provide the list of input devices.
machine # [    9.917900] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       If no devices become available, reconfigure udev or disable AutoAddDevices.
machine # [    9.920209] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loader magic: 0x640e20
machine # [    9.922226] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module ABI versions:
machine # [    9.926118] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       X.Org ANSI C Emulation: 0.4
machine # [    9.929499] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       X.Org Video Driver: 25.2
machine # [    9.931231] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       X.Org XInput driver : 24.4
machine # [    9.933424] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       X.Org Server Extension : 10.0
machine # [    9.935498] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (++) using VT number 2
machine # [    9.944031] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: took control of session /org/freedesktop/login1/session/_31
machine # [    9.947145] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) xfree86: Adding drm device (/dev/dri/card0)
machine # [    9.949507] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Platform probe for /sys/devices/pci0000:00/0000:00:02.0/drm/card0
machine # [    9.960178] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/dri/card0 226:0 fd 14 paused 0
machine # [    9.978642] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (--) PCI:*(0@0:2:0) 1234:1111:1af4:1100 rev 2, Mem @ 0xfd000000/16777216, 0xfebd0000/4096, BIOS @ 0x????????/131072
machine # [    9.981292] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (WW) Open ACPI failed (/var/run/acpid.socket) (No such file or directory)
machine # [    9.983692] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) "glx" will be loaded by default.
machine # [    9.985994] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) LoadModule: "glx"
machine # [    9.992449] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading /nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/extensions/libglx.so
machine # [    9.997180] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module glx: vendor="X.Org Foundation"
machine # [   10.000185] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       compiled for 1.21.1.8, module version = 1.0.0
machine # [   10.003133] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       ABI class: X.Org Server Extension, version 10.0
machine # [   10.007361] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) LoadModule: "modesetting"
machine # [   10.009839] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading /nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/drivers/modesetting_drv.so
machine # [   10.012711] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module modesetting: vendor="X.Org Foundation"
machine # [   10.019700] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       compiled for 1.21.1.8, module version = 1.21.1
machine # [   10.028314] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Module class: X.Org Video Driver
machine # [   10.032500] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       ABI class: X.Org Video Driver, version 25.2
machine # [   10.035904] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modesetting: Driver for Modesetting Kernel Drivers: kms
machine # [   10.045737] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): using drv /dev/dri/card0
machine # [   10.050198] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (WW) VGA arbiter: cannot open kernel arbiter, no multi-card support
machine # [   10.057188] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): Depth 24, (==) framebuffer bpp 32
machine # [   10.061503] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): RGB weight 888
machine # [   10.066214] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): Default visual is TrueColor
machine # [   10.070749] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading sub module "glamoregl"
machine # [   10.072767] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) LoadModule: "glamoregl"
machine # [   10.091485] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading /nix/store/1f18mxkjgkaxkyqmnh4z0yqsalp2h4pb-xorg-server-21.1.8/lib/xorg/modules/libglamoregl.so
machine # [   10.110901] avahi-daemon[643]: Leaving mDNS multicast group on interface eth0.IPv6 with address fe80::c95f:9e57:c93d:8.
machine # [   10.113823] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module glamoregl: vendor="X.Org Foundation"
machine # [   10.118617] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       compiled for 1.21.1.8, module version = 1.0.1
machine # [   10.123727] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       ABI class: X.Org ANSI C Emulation, version 0.4
machine # [   10.131460] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: pci id for fd 14: 1234:1111, driver (null)
machine # [   10.138690] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: MESA-LOADER: failed to open bochs-drm: /run/opengl-driver/lib/dri/bochs-drm_dri.so: cannot open shared object file: No such file or directory (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   10.147436] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: MESA-LOADER: failed to open zink: /run/opengl-driver/lib/dri/zink_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   10.157790] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: MESA-LOADER: failed to open kms_swrast: /run/opengl-driver/lib/dri/kms_swrast_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   10.162251] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   10.167909] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: couldn't get display device
machine # [   10.171279] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): glamor initialization failed
machine # [   10.175323] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): ShadowFB: preferred NO, enabled NO
machine # [   10.179323] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Output Virtual-1 using monitor section Monitor[0]
machine # [   10.183170] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Up to 1 crtcs needed for screen.
machine # [   10.185410] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Allocated crtc nr. 0 to this screen.
machine # [   10.188807] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): EDID for output Virtual-1
machine # [   10.192117] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Manufacturer: RHT  Model: 1234  Serial#: 0
machine # [   10.195066] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Year: 2014  Week: 42
machine # [   10.205960] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): EDID Version: 1.4
machine # [   10.207978] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Digital Display Input
machine # [   10.209674] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): 8 bits per channel
machine # [   10.211207] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Digital interface is DisplayPort
machine # [   10.214708] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Max Image Size [cm]: horiz.: 32  vert.: 20
machine # [   10.216517] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Gamma: 2.20
machine # [   10.217950] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): No DPMS capabilities specified
machine # [   10.220544] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Supported color encodings: RGB 4:4:4
machine # [   10.223437] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Default color space is primary color space
machine # [   10.226060] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): First detailed timing is preferred mode
machine # [   10.228514] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Preferred mode is native pixel format and refresh rate
machine # [   10.230888] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): redX: 0.640 redY: 0.330   greenX: 0.300 greenY: 0.600
machine # [   10.233317] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): blueX: 0.150 blueY: 0.060   whiteX: 0.312 whiteY: 0.329
machine # [   10.235785] avahi-daemon[643]: Joining mDNS multicast group on interface eth0.IPv6 with address fec0::8e9d:e54e:df79:f5f0.
machine # [   10.237745] systemd[905]: Started D-Bus User Message Bus.
machine # [   10.239065] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Supported established timings:
machine # [   10.241341] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): 640x480@60Hz
machine # [   10.243738] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): 800x600@60Hz
machine # [   10.247610] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): 1024x768@60Hz
machine # [   10.250173] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Manufacturer's mask: 0
machine # [   10.252169] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Supported standard timings:
machine # [   10.254909] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #0: hsize: 2048  vsize 1152  refresh: 60  vid: 49377
machine # [   10.258277] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #1: hsize: 1920  vsize 1080  refresh: 60  vid: 49361
machine # [   10.261102] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #2: hsize: 1920  vsize 1200  refresh: 60  vid: 209
machine # [   10.263450] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #3: hsize: 1600  vsize 1200  refresh: 60  vid: 16553
machine # [   10.265805] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #4: hsize: 1680  vsize 1050  refresh: 60  vid: 179
machine # [   10.268328] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #5: hsize: 1440  vsize 900  refresh: 60  vid: 149
machine # [   10.270692] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #6: hsize: 1280  vsize 1024  refresh: 60  vid: 32897
machine # [   10.273298] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): #7: hsize: 1280  vsize 960  refresh: 60  vid: 16513
machine # [   10.275525] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Supported detailed timing:
machine # [   10.279580] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): clock: 107.3 MHz   Image Size:  325 x 203 mm
machine # [   10.283301] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): h_active: 1280  h_sync: 1600  h_sync_end 1638 h_blank_end 1728 h_border: 0
machine # [   10.286925] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): v_active: 800  v_sync: 804  v_sync_end 808 v_blanking: 828 v_border: 0
machine # [   10.289394] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Established timings III: (not decoded)
machine # [   10.291698] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Ranges: V min: 50 V max: 125 Hz, H min: 30 H max: 160 kHz,
machine # [   10.294211] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Monitor name: QEMU Monitor
machine # [   10.298308] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Number of EDID sections to follow: 1
machine # [   10.300515] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): EDID (in hex):
machine # [   10.303350] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00ffffffffffff004914341200000000
machine # [   10.306368] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      2a180104a520147806ee91a3544c9926
machine # [   10.311724] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      0f5054210800e1c0d1c0d100a940b300
machine # [   10.315456] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      950081808140ea2900c051201c304026
machine # [   10.317728] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      444045cb10000018000000f7000a0040
machine # [   10.319847] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      82002820000000000000000000fd0032
machine # [   10.322079] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      7d1ea0ff010a202020202020000000fc
machine # [   10.324402] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      0051454d55204d6f6e69746f720a013a
machine # [   10.326820] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      02030b00467d6560591f610000001000
machine # [   10.329135] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00000000000000000000000000000000
machine # [   10.331372] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      10000000000000000000000000000000
machine # [   10.333673] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00001000000000000000000000000000
machine # [   10.335983] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00000000100000000000000000000000
machine # [   10.338817] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00000000000010000000000000000000
machine # [   10.344272] systemd[905]: Reached target Main User Target.
machine # [   10.346398] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      00000000000000001000000000000000
machine # [   10.348912] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0):      0000000000000000000000000000002f
machine # [   10.351117] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Printing probed modes for output Virtual-1
machine # [   10.353330] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1024x768"x60.0   65.00  1024 1048 1184 1344  768 771 777 806 -hsync -vsync (48.4 kHz UeP)
machine # [   10.356274] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1280x800"x75.0  107.30  1280 1600 1638 1728  800 804 808 828 -hsync -vsync (62.1 kHz eP)
machine # [   10.359240] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1920x1080"x60.0  148.50  1920 2008 2052 2200  1080 1084 1089 1125 -hsync -vsync (67.5 kHz e)
machine # [   10.361944] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1920x1080"x50.0  148.50  1920 2448 2492 2640  1080 1084 1089 1125 +hsync +vsync (56.2 kHz e)
machine # [   10.364164] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1600x1200"x60.0  162.00  1600 1664 1856 2160  1200 1201 1204 1250 +hsync +vsync (75.0 kHz e)
machine # [   10.367342] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1680x1050"x60.0  146.25  1680 1784 1960 2240  1050 1053 1059 1089 -hsync +vsync (65.3 kHz e)
machine # [   10.372598] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1400x1050"x60.0  121.75  1400 1488 1632 1864  1050 1053 1057 1089 -hsync +vsync (65.3 kHz e)
machine # [   10.378079] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1280x1024"x60.0  108.00  1280 1328 1440 1688  1024 1025 1028 1066 +hsync +vsync (64.0 kHz e)
machine # [   10.380664] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1440x900"x59.9  106.50  1440 1520 1672 1904  900 903 909 934 -hsync +vsync (55.9 kHz e)
machine # [   10.382758] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1280x960"x60.0  108.00  1280 1376 1488 1800  960 961 964 1000 +hsync +vsync (60.0 kHz e)
machine # [   10.384873] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1360x768"x60.0   85.50  1360 1424 1536 1792  768 771 777 795 +hsync +vsync (47.7 kHz e)
machine # [   10.387072] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "1280x768"x59.9   79.50  1280 1344 1472 1664  768 771 778 798 -hsync +vsync (47.8 kHz e)
machine # [   10.389550] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "800x600"x60.3   40.00  800 840 968 1056  600 601 605 628 +hsync +vsync (37.9 kHz e)
machine # [   10.391609] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "640x480"x60.0   25.20  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
machine # [   10.393704] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Modeline "640x480"x59.9   25.18  640 656 752 800  480 490 492 525 -hsync -vsync (31.5 kHz e)
machine # [   10.395831] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Output Virtual-1 connected
machine # [   10.397361] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Using user preference for initial modes
machine # [   10.399445] systemd[905]: Startup finished in 1.231s.
machine # [   10.400381] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Output Virtual-1 using initial mode 1024x768 +0+0
machine # [   10.402492] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): Using gamma correction (1.0, 1.0, 1.0)
machine # [   10.406445] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): DPI set to (96, 96)
machine # [   10.408414] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading sub module "fb"
machine # [   10.411275] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) LoadModule: "fb"
machine # [   10.413863] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module "fb" already built-in
machine # [   10.415810] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): Backing store enabled
machine # [   10.417737] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): Silken mouse enabled
machine # [   10.419729] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Initializing kms color map for depth 24, 8 bpc.
machine # [   10.421986] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (==) modeset(0): DPMS enabled
machine # [   10.424141] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension Generic Event Extension
machine # [   10.426428] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension SHAPE
machine # [   10.427989] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension MIT-SHM
machine # [   10.429486] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XInputExtension
machine # [   10.431045] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XTEST
machine # [   10.432686] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension BIG-REQUESTS
machine # [   10.434375] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension SYNC
machine # [   10.437590] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XKEYBOARD
machine # [   10.442055] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XC-MISC
machine # [   10.444452] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension SECURITY
machine # [   10.445901] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XFIXES
machine # [   10.447327] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension RENDER
machine # [   10.448695] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension RANDR
machine # [   10.450600] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension COMPOSITE
machine # [   10.452191] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension DAMAGE
machine # [   10.453635] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension MIT-SCREEN-SAVER
machine # [   10.455226] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension DOUBLE-BUFFER
machine # [   10.456648] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension RECORD
machine # [   10.458162] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension DPMS
machine # [   10.459611] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension Present
machine # [   10.461363] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension DRI3
machine # [   10.463308] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension X-Resource
machine # [   10.465620] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XVideo
machine # [   10.467437] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XVideo-MotionCompensation
machine # [   10.471525] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension GLX
machine # [   10.473893] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) AIGLX: Screen 0 is not DRI2 capable
machine # [   10.476466] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (EE) AIGLX error: dlopen of /run/opengl-driver/lib/dri/swrast_dri.so failed (/run/opengl-driver/lib/dri/swrast_dri.so: unsupported version 0 of Verneed record)
machine # [   10.479621] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (EE) AIGLX error: unable to load driver swrast
machine # [   10.481212] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (EE) GLX: could not load software renderer
machine # [   10.482942] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) GLX: no usable GL providers found for screen 0
machine # [   10.484582] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XFree86-VidModeExtension
machine # [   10.486168] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XFree86-DGA
machine # [   10.487629] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension XFree86-DRI
machine # [   10.489381] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Initializing extension DRI2
machine # [   10.490825] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Damage tracking initialized
machine # [   10.492350] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Setting screen physical size to 270 x 203
machine # [   10.539304] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XKB: Reusing cached keymap
machine # [   10.555834] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device Power Button (/dev/input/event2)
machine # [   10.557777] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Power Button: Applying InputClass "Keyboard catchall"
machine # [   10.559681] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Power Button: Applying InputClass "evdev keyboard catchall"
machine # [   10.561994] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Power Button: Applying InputClass "libinput keyboard catchall"
machine # [   10.564337] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) LoadModule: "libinput"
machine # [   10.584092] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Loading /nix/store/3z2ygadkqp004kzkii7ir874sr411zhf-xf86-input-libinput-1.3.0/lib/xorg/modules/input/libinput_drv.so
machine # [   10.610495] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Module libinput: vendor="X.Org Foundation"
machine # [   10.612214] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       compiled for 1.21.1.8, module version = 1.3.0
machine # [   10.615491] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Module class: X.Org XInput Driver
machine # [   10.617472] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       ABI class: X.Org XInput driver, version 24.4
machine # [   10.619155] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'Power Button'
machine # [   10.620763] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event2 13:66 fd 22 paused 0
machine # [   10.622564] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   10.624165] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "Power Button"
machine # [   10.625672] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event2"
machine # [   10.627688] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event2"
machine # [   10.630670] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   10.632593] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "66"
machine # [   10.634428] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input3/event2"
machine # [   10.637301] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbModel" "pc104"
machine # [   10.639923] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbLayout" "us"
machine # [   10.642199] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbOptions" "terminate:ctrl_alt_bksp"
machine # [   10.644359] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbVariant" ""
machine # [   10.645947] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   10.647506] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "22"
machine # [   10.649067] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Power Button: always reports core events
machine # [   10.650619] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event2"
machine # [   10.686768] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event2"
machine # [   10.689027] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event2  - Power Button: is tagged by udev as: Keyboard
machine # [   10.690661] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event2  - Power Button: device is a keyboard
machine # [   10.692467] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event2  - Power Button: device removed
machine # [   10.694271] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/LNXSYSTM:00/LNXPWRBN:00/input/input3/event2"
machine # [   10.696161] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "Power Button" (type: KEYBOARD, id 6)
machine # [   10.699494] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_model" "pc104"
machine # [   10.700928] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_layout" "us"
machine # [   10.702520] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (WW) Option "xkb_variant" requires a string value
machine # [   10.705039] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
machine # [   10.761354] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event2"
machine # [   10.763299] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event2  - Power Button: is tagged by udev as: Keyboard
machine # [   10.765077] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event2  - Power Button: device is a keyboard
machine # [   10.768256] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device QEMU QEMU USB Tablet (/dev/input/event1)
machine # [   10.770050] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: Applying InputClass "evdev pointer catchall"
machine # [   10.771689] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: Applying InputClass "libinput pointer catchall"
machine # [   10.773336] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: Applying InputClass "libinput mouse configuration"
machine # [   10.775030] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'QEMU QEMU USB Tablet'
machine # [   10.908183] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event1 13:65 fd 25 paused 0
machine # [   10.920525] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   10.937207] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "QEMU QEMU USB Tablet"
machine # [   10.946162] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event1"
machine # [   10.956460] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event1"
machine # [   10.962728] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   10.966372] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "65"
machine # [   10.968342] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2/event1"
machine # [   10.973146] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   10.975416] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "AccelProfile" "adaptive"
machine # [   11.016775] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "LeftHanded" "off"
machine # [   11.018167] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "MiddleEmulation" "on"
machine # [   11.019482] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "NaturalScrolling" "off"
machine # [   11.021472] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "ScrollMethod" "twofinger"
machine # [   11.023101] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "HorizontalScrolling" "on"
machine # [   11.024570] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "SendEventsMode" "enabled"
machine # [   11.026398] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "Tapping" "on"
machine # [   11.027774] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "TappingDragLock" "on"
machine # [   11.029104] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "DisableWhileTyping" "off"
machine # [   11.030452] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "25"
machine # [   11.031621] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: always reports core events
machine # [   11.033104] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event1"
machine # [   11.034448] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event1"
machine # [   11.035785] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event1  - QEMU QEMU USB Tablet: is tagged by udev as: Mouse
machine # [   11.037319] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event1  - QEMU QEMU USB Tablet: device is a pointer
machine # [   11.038893] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event1  - QEMU QEMU USB Tablet: device removed
machine # [   11.040358] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "NaturalScrolling" "off"
machine # [   11.041675] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "SendEventsMode" "enabled"
machine # [   11.043301] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "LeftHanded" "off"
machine # [   11.044645] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "MiddleEmulation" "on"
machine # [   11.046353] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "HorizontalScrolling" "on"
machine # [   11.047957] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:01.2/usb1/1-1/1-1:1.0/0003:0627:0001.0001/input/input2/event1"
machine # [   11.050173] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "QEMU QEMU USB Tablet" (type: MOUSE, id 7)
machine # [   11.051891] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "AccelerationScheme" "none"
machine # [   11.053556] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: (accel) selected scheme none/0
machine # [   11.066726] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: (accel) acceleration factor: 2.000
machine # [   11.068340] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU QEMU USB Tablet: (accel) acceleration threshold: 4
machine # [   11.069997] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event1"
machine # [   11.071372] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event1  - QEMU QEMU USB Tablet: is tagged by udev as: Mouse
machine # [   11.072960] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event1  - QEMU QEMU USB Tablet: device is a pointer
machine # [   11.075450] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device QEMU QEMU USB Tablet (/dev/input/mouse0)
machine # [   11.082743] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) No input driver specified, ignoring this device.
machine # [   11.085234] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) This device may have been added with another device file.
machine # [   11.087127] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device QEMU Virtio Keyboard (/dev/input/event3)
machine # [   11.088996] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU Virtio Keyboard: Applying InputClass "Keyboard catchall"
machine # [   11.090829] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU Virtio Keyboard: Applying InputClass "evdev keyboard catchall"
machine # [   11.092531] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU Virtio Keyboard: Applying InputClass "libinput keyboard catchall"
machine # [   11.094334] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'QEMU Virtio Keyboard'
machine # [   11.096051] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event3 13:67 fd 26 paused 0
machine # [   11.097813] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   11.099309] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "QEMU Virtio Keyboard"
machine # [   11.100937] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event3"
machine # [   11.102475] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event3"
machine # [   11.104119] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   11.105591] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "67"
machine # [   11.107560] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:0a.0/virtio7/input/input4/event3"
machine # [   11.112177] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbModel" "pc104"
machine # [   11.114510] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbLayout" "us"
machine # [   11.116402] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbOptions" "terminate:ctrl_alt_bksp"
machine # [   11.118089] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbVariant" ""
machine # [   11.119649] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   11.121154] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "26"
machine # [   11.122581] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) QEMU Virtio Keyboard: always reports core events
machine # [   11.124125] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event3"
machine # [   11.125616] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event3"
machine # [   11.127771] gdm-x-session[920]: Gdm: Running session message bus
machine # [   11.128996] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event3  - QEMU Virtio Keyboard: is tagged by udev as: Keyboard
machine # [   11.130844] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event3  - QEMU Virtio Keyboard: device is a keyboard
machine # [   11.132530] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event3  - QEMU Virtio Keyboard: device removed
machine # [   11.134134] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/pci0000:00/0000:00:0a.0/virtio7/input/input4/event3"
machine # [   11.136228] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "QEMU Virtio Keyboard" (type: KEYBOARD, id 8)
machine # [   11.141162] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_model" "pc104"
machine # [   11.144281] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_layout" "us"
machine # [   11.146816] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (WW) Option "xkb_variant" requires a string value
machine # [   11.148632] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
machine # [   11.150247] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XKB: Reusing cached keymap
machine # [   11.151739] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event3"
machine # [   11.153233] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event3  - QEMU Virtio Keyboard: is tagged by udev as: Keyboard
machine # [   11.154988] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event3  - QEMU Virtio Keyboard: device is a keyboard
machine # [   11.156784] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device AT Translated Set 2 keyboard (/dev/input/event0)
machine # [   11.158668] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) AT Translated Set 2 keyboard: Applying InputClass "Keyboard catchall"
machine # [   11.160555] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) AT Translated Set 2 keyboard: Applying InputClass "evdev keyboard catchall"
machine # [   11.162467] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) AT Translated Set 2 keyboard: Applying InputClass "libinput keyboard catchall"
machine # [   11.164294] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'AT Translated Set 2 keyboard'
machine # [   11.166135] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event0 13:64 fd 27 paused 0
machine # [   11.167840] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   11.169437] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "AT Translated Set 2 keyboard"
machine # [   11.171652] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event0"
machine # [   11.179773] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event0"
machine # [   11.183672] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   11.185163] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "64"
machine # [   11.186724] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/platform/i8042/serio0/input/input0/event0"
machine # [   11.189338] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbModel" "pc104"
machine # [   11.190833] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbLayout" "us"
machine # [   11.192855] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbOptions" "terminate:ctrl_alt_bksp"
machine # [   11.194662] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "XkbVariant" ""
machine # [   11.196172] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   11.197684] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "27"
machine # [   11.207176] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) AT Translated Set 2 keyboard: always reports core events
machine # [   11.212873] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event0"
machine # [   11.214604] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event0"
machine # [   11.216170] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event0  - AT Translated Set 2 keyboard: is tagged by udev as: Keyboard
machine # [   11.218479] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event0  - AT Translated Set 2 keyboard: device is a keyboard
machine # [   11.220353] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event0  - AT Translated Set 2 keyboard: device removed
machine # [   11.223230] gdm-x-session[920]: GLib-GIO: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
machine # [   11.227078] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio0/input/input0/event0"
machine # [   11.236268] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "AT Translated Set 2 keyboard" (type: KEYBOARD, id 9)
machine # [   11.240935] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_model" "pc104"
machine # [   11.244176] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_layout" "us"
machine # [   11.246359] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (WW) Option "xkb_variant" requires a string value
machine # [   11.248765] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "xkb_options" "terminate:ctrl_alt_bksp"
machine # [   11.250659] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XKB: Reusing cached keymap
machine # [   11.255257] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event0"
machine # [   11.256986] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event0  - AT Translated Set 2 keyboard: is tagged by udev as: Keyboard
machine # [   11.260351] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event0  - AT Translated Set 2 keyboard: device is a keyboard
machine # [   11.262214] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device VirtualPS/2 VMware VMMouse (/dev/input/event5)
machine # [   11.264503] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "evdev pointer catchall"
machine # [   11.267339] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "libinput pointer catchall"
machine # [   11.277149] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "libinput mouse configuration"
machine # [   11.285397] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'VirtualPS/2 VMware VMMouse'
machine # [   11.287247] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event5 13:69 fd 28 paused 0
machine # [   11.290735] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   11.292927] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "VirtualPS/2 VMware VMMouse"
machine # [   11.295358] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event5"
machine # [   11.297917] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event5"
machine # [   11.302342] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   11.313538] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "69"
machine # [   11.318200] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input5/event5"
machine # [   11.320583] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   11.323906] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "AccelProfile" "adaptive"
machine # [   11.325993] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "LeftHanded" "off"
machine # [   11.329862] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "MiddleEmulation" "on"
machine # [   11.333619] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "NaturalScrolling" "off"
machine # [   11.335739] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "ScrollMethod" "twofinger"
machine # [   11.346983] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "HorizontalScrolling" "on"
machine # [   11.353132] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "SendEventsMode" "enabled"
machine # [   11.357191] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "Tapping" "on"
machine # [   11.368085] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "TappingDragLock" "on"
machine # [   11.373328] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "DisableWhileTyping" "off"
machine # [   11.377424] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "28"
machine # [   11.379478] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: always reports core events
machine # [   11.381348] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event5"
machine # [   11.385714] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event5"
machine # [   11.387257] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event5  - VirtualPS/2 VMware VMMouse: is tagged by udev as: Mouse
machine # [   11.389074] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event5  - VirtualPS/2 VMware VMMouse: device is a pointer
machine # [   11.391242] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event5  - VirtualPS/2 VMware VMMouse: device removed
machine # [   11.392950] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "AccelProfile" "adaptive"
machine # [   11.395754] gdm-x-session[920]: Gdm: session message bus already running, not starting another one
machine # [   11.398990] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) libinput: VirtualPS/2 VMware VMMouse: Step value 0 was provided, libinput Fallback acceleration function is used.
machine # [   11.401196] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) libinput: VirtualPS/2 VMware VMMouse: Step value 0 was provided, libinput Fallback acceleration function is used.
machine # [   11.404203] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) libinput: VirtualPS/2 VMware VMMouse: Step value 0 was provided, libinput Fallback acceleration function is used.
machine # [   11.407070] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "NaturalScrolling" "off"
machine # [   11.409123] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "SendEventsMode" "enabled"
machine # [   11.411217] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "LeftHanded" "off"
machine # [   11.412724] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "ScrollMethod" "twofinger"
machine # [   11.414204] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "HorizontalScrolling" "on"
machine # [   11.415689] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input5/event5"
machine # [   11.417617] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "VirtualPS/2 VMware VMMouse" (type: MOUSE, id 10)
machine # [   11.419542] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (EE) libinput: VirtualPS/2 VMware VMMouse: Failed to set scroll to twofinger
machine # [   11.421388] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "AccelerationScheme" "none"
machine # [   11.423643] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) selected scheme none/0
machine # [   11.425415] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) acceleration factor: 2.000
machine # [   11.427413] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) acceleration threshold: 4
machine # [   11.430512] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event5"
machine # [   11.431992] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event5  - VirtualPS/2 VMware VMMouse: is tagged by udev as: Mouse
machine # [   11.433698] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event5  - VirtualPS/2 VMware VMMouse: device is a pointer
machine # [   11.435355] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (EE) libinput: VirtualPS/2 VMware VMMouse: Failed to set scroll to twofinger
machine # [   11.437583] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device VirtualPS/2 VMware VMMouse (/dev/input/mouse2)
machine # [   11.440189] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) No input driver specified, ignoring this device.
machine # [   11.442211] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) This device may have been added with another device file.
machine # [   11.444412] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device VirtualPS/2 VMware VMMouse (/dev/input/event4)
machine # [   11.446399] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "evdev pointer catchall"
machine # [   11.448528] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "libinput pointer catchall"
machine # [   11.450378] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: Applying InputClass "libinput mouse configuration"
machine # [   11.452355] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) Using input driver 'libinput' for 'VirtualPS/2 VMware VMMouse'
machine # [   11.454149] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) systemd-logind: got fd for /dev/input/event4 13:68 fd 29 paused 0
machine # [   11.455972] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "_source" "server/udev"
machine # [   11.457547] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "name" "VirtualPS/2 VMware VMMouse"
machine # [   11.459608] gdm-x-session[920]: GLib-GIO: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
machine # [   11.463298] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "path" "/dev/input/event4"
machine # [   11.466089] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "device" "/dev/input/event4"
machine # [   11.468632] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "major" "13"
machine # [   11.470926] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "minor" "68"
machine # [   11.473169] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input6/event4"
machine # [   11.476064] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "driver" "libinput"
machine # [   11.477719] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "AccelProfile" "adaptive"
machine # [   11.479360] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "LeftHanded" "off"
machine # [   11.481050] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "MiddleEmulation" "on"
machine # [   11.482548] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "NaturalScrolling" "off"
machine # [   11.484888] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "ScrollMethod" "twofinger"
machine # [   11.486772] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "HorizontalScrolling" "on"
machine # [   11.488345] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "SendEventsMode" "enabled"
machine # [   11.491265] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "Tapping" "on"
machine # [   11.492818] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "TappingDragLock" "on"
machine # [   11.496825] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "DisableWhileTyping" "off"
machine # [   11.498607] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]:       Option "fd" "29"
machine # [   11.500593] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: always reports core events
machine # [   11.502534] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event4"
machine # [   11.504340] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event4"
machine # [   11.505850] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event4  - VirtualPS/2 VMware VMMouse: is tagged by udev as: Mouse
machine # [   11.507565] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event4  - VirtualPS/2 VMware VMMouse: device is a pointer
machine # [   11.509293] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event4  - VirtualPS/2 VMware VMMouse: device removed
machine # [   11.511126] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "NaturalScrolling" "off"
machine # [   11.512636] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "SendEventsMode" "enabled"
machine # [   11.514143] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "LeftHanded" "off"
machine # [   11.516502] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "MiddleEmulation" "on"
machine # [   11.518556] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "HorizontalScrolling" "on"
machine # [   11.520518] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "config_info" "udev:/sys/devices/platform/i8042/serio1/input/input6/event4"
machine # [   11.522478] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) XINPUT: Adding extended input device "VirtualPS/2 VMware VMMouse" (type: MOUSE, id 11)
machine # [   11.524682] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "AccelerationScheme" "none"
machine # [   11.527509] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) selected scheme none/0
machine # [   11.530586] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) acceleration factor: 2.000
machine # [   11.532901] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) VirtualPS/2 VMware VMMouse: (accel) acceleration threshold: 4
machine # [   11.535140] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (**) Option "Device" "/dev/input/event4"
machine # [   11.536627] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event4  - VirtualPS/2 VMware VMMouse: is tagged by udev as: Mouse
machine # [   11.538603] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) event4  - VirtualPS/2 VMware VMMouse: device is a pointer
machine # [   11.540329] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) config/udev: Adding input device VirtualPS/2 VMware VMMouse (/dev/input/mouse1)
machine # [   11.542194] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) No input driver specified, ignoring this device.
machine # [   11.543983] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) This device may have been added with another device file.
machine # [   11.546339] gdm[888]: Gdm: GdmManager: trying to register new display
machine # [   11.547676] gdm[888]: Gdm: GdmCommon: Found session 1 for PID 920, using
machine # [   11.548856] gdm[888]: Gdm: GdmSession: Setting display device: tty2
machine # [   11.550069] gdm[888]: Gdm: using ut_user alice
machine # [   11.551228] gdm[888]: Gdm: Writing login record
machine # [   11.552361] gdm[888]: Gdm: using ut_type USER_PROCESS
machine # [   11.553531] gdm[888]: Gdm: using ut_tv time 1693232933
machine # [   11.554678] gdm[888]: Gdm: using ut_pid 920
machine # [   11.559416] gdm[888]: Gdm: using ut_host :0
machine # [   11.561464] gdm[888]: Gdm: using ut_line :0
machine # [   11.562514] gdm[888]: Gdm: Writing wtmp session record to /var/log/wtmp
machine # [   11.564579] gdm[888]: Gdm: Adding or updating utmp record for login
machine # [   11.566065] gdm[888]: Gdm: GdmLocalDisplayFactory: display status changed: 2
machine # [   11.567112] gdm-x-session[920]: Gdm: Running X session
machine # [   11.567979] gdm-x-session[920]: Gdm: gdm-x-session: Session will register itself
machine # [   11.773782] xsession[934]: gnome-session-binary[934]: DEBUG(+): Enabling debugging
machine # [   11.774965] gnome-session-binary[934]: DEBUG(+): Enabling debugging
machine # [   11.898906] dbus-daemon[912]: [session uid=1000 pid=912] Activating via systemd: service name='org.a11y.Bus' unit='at-spi-dbus-bus.service' requested by ':1.2' (uid=1000 pid=952 comm="/nix/store/zfs74gjqbbn9yyrpgba1s07x0svzz8b5-gnome-" label="kernel")
machine # [   11.910543] systemd[905]: Starting Accessibility services bus...
machine # [   11.963472] dbus-daemon[912]: [session uid=1000 pid=912] Successfully activated service 'org.a11y.Bus'
machine # [   11.965052] systemd[905]: Started Accessibility services bus.
machine # [   12.003549] xsession[961]: gnome-session-is-accelerated: No hardware 3D support.
machine # [   12.008500] xsession[952]: gnome-session-check-accelerated: GL Helper exited with code 256
machine # [   12.108378] xsession[962]: libEGL warning: DRI2: failed to authenticate
machine # [   12.110472] xsession[962]: libEGL warning: MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   12.112802] gnome-session-c[962]: eglInitialize() failed
machine # [   12.131282] xsession[952]: gnome-session-check-accelerated: GLES Helper exited with code 256
machine # [   12.139705] xsession[934]: gnome-session-binary[934]: DEBUG(+): hardware acceleration check failed: Child process exited with code 1
machine # [   12.142096] gnome-session-binary[934]: DEBUG(+): hardware acceleration check failed: Child process exited with code 1
machine # [   12.201343] at-spi-bus-launcher[960]: dbus-daemon[960]: Activating service name='org.a11y.atspi.Registry' requested by ':1.2' (uid=1000 pid=963 comm="/nix/store/zfs74gjqbbn9yyrpgba1s07x0svzz8b5-gnome-" label="kernel")
machine # [   12.228932] at-spi-bus-launcher[960]: dbus-daemon[960]: Successfully activated service 'org.a11y.atspi.Registry'
machine # [   12.236181] at-spi-bus-launcher[965]: SpiRegistry daemon is running with well-known name - org.a11y.atspi.Registry
machine # [   16.805435] systemd[1]: NetworkManager-dispatcher.service: Deactivated successfully.
machine # [   17.279568] xsession[999]: gnome-session-is-accelerated: No hardware 3D support.
machine # [   17.294577] xsession[963]: gnome-session-check-accelerated: GL Helper exited with code 256
machine # [   17.390409] xsession[1000]: libEGL warning: MESA-LOADER: failed to open swrast: /run/opengl-driver/lib/dri/swrast_dri.so: unsupported version 0 of Verneed record (search paths /run/opengl-driver/lib/dri, suffix _dri)
machine # [   17.393180] gnome-session-c[1000]: eglInitialize() failed
machine # [   17.400515] xsession[963]: gnome-session-check-accelerated: GLES Helper exited with code 256
machine # [   17.407279] xsession[934]: gnome-session-binary[934]: WARNING: software acceleration check failed: Child process exited with code 1
machine # [   17.410921] gnome-session-binary[934]: WARNING: software acceleration check failed: Child process exited with code 1
machine # [   17.496265] dbus-daemon[912]: [session uid=1000 pid=912] Activating via systemd: service name='org.gtk.vfs.Daemon' unit='gvfs-daemon.service' requested by ':1.5' (uid=1000 pid=1001 comm="/nix/store/zfs74gjqbbn9yyrpgba1s07x0svzz8b5-gnome-" label="kernel")
machine # [   17.505365] systemd[905]: Starting Virtual filesystem service...
machine # [   17.565220] dbus-daemon[912]: [session uid=1000 pid=912] Successfully activated service 'org.gtk.vfs.Daemon'
machine # [   17.566665] systemd[905]: Started Virtual filesystem service.
machine # [   17.957334] /nix/store/7a5p672hndmsx00sf8615vy9r14bwizs-gdm-44.1/libexec/gdm-x-session[922]: (II) modeset(0): Disabling kernel dirty updates, not required.
machine # [   19.050351] gdm-autologin][893]: accountsservice: ActUserManager: sending user-changed signal for user alice
machine # [   19.052327] gdm-autologin][893]: accountsservice: ActUserManager: sent user-changed signal for user alice
machine # [   19.053578] gdm-autologin][893]: accountsservice: ActUserManager: updating user alice
machine # [   19.054912] gdm[888]: accountsservice: ActUserManager: sending user-changed signal for user alice
machine # [   19.056221] gdm[888]: accountsservice: ActUserManager: sent user-changed signal for user alice
machine # [   19.057557] gdm[888]: accountsservice: ActUserManager: updating user alice
machine # [   19.302537] gdm-autologin][893]: accountsservice: ActUserManager: sending user-changed signal for user alice
machine # [   19.308905] gdm-autologin][893]: accountsservice: ActUserManager: sent user-changed signal for user alice
machine # [   19.314528] gdm-autologin][893]: accountsservice: ActUserManager: updating user alice
machine # [   19.318943] gdm[888]: accountsservice: ActUserManager: sending user-changed signal for user alice
machine # [   19.323862] gdm[888]: accountsservice: ActUserManager: sent user-changed signal for user alice
machine # [   19.331284] gdm[888]: accountsservice: ActUserManager: updating user alice
machine # [   37.316296] systemd[1]: systemd-hostnamed.service: Deactivated successfully.

```
