From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM: can't launch a wayland session while using NVIDIA's proprietary driver
Date: Mon, 03 Jan 2022 17:06:26 +0000
Message-ID: <153355.c1004229473@nixpkgs.nixlore.dev>
In-Reply-To: <153355@nixpkgs.nixlore.dev>
References: <153355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153355#issuecomment-1004229473
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
Jan 03 18:01:06 astronaut systemd[1]: Starting X11 Server...
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: Enabling debugging
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: Changing user:group to gdm:gdm
Jan 03 18:01:06 astronaut systemd[1]: Started X11 Server.
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: Successfully connected to D-Bus
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmManager: GDM starting to manage displays
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: enumerating seats from logind
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: System supports graphics
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: Getting session type (prefers wayland, falling back: no)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: New displays on seat0 will use wayland
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: id: (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: session class: greeter
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: initial: no
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: allow timed login: yes
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: local: yes
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: supported session types: (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: session type: wayland
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: supported session types: wayland:x11
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: seat0
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: initial: yes
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/38154816 to store
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/38154816
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/38154816
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Checking kernel command buffer initrd=\efi\nixos\in0r6m3ny293cvj6c3lyl37qbn99vhcs-initrd-linux-5.15.11-initrd.efi init=/nix/store/h63yvygdil2ahasnb7ldy1cxq42q9sqk-nixos-system-astronaut-22.05.20211231.59bfda7/init intel_iommu=on iommu=pt pcie_acs_override=downstream,multifunction vfio-pci.ids=10de:1e84,10de:10f8,10de:1ad8,10de:1ad9 loglevel=4 nvidia-drm.modeset=1
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: doing initial setup? no
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: prepare display
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Got automatic login details for display: 0
Jan 03 18:01:06 astronaut gdm[5018]: GdmDBusUtils: Registered DBus error domain 'gdm-session-worker-error-quark'
Jan 03 18:01:06 astronaut gdm[5018]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for worker for session
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-GSE6mr8t
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x2489000)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-tgPRef4B
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Created user session for user 132 on display /org/gnome/DisplayManager/Displays/38154816 (seat seat0)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Running greeter
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Creating greeter for (null) (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLaunchEnvironment: Starting...
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLaunchEnvironment: Setting up run time dir /var/run/gdm/greeter
Jan 03 18:01:06 astronaut gdm[5018]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for worker for session
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-AaFpaBhT
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x2489130)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-ex7ugAff
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: (null)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x2489130)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Starting worker...
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-session-worker
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 5026
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: setting session to type 'wayland'
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 1
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: received VT change event
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT is 2 at startup
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: Enabling debugging
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-AaFpaBhT
Jan 03 18:01:06 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463660
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from worker
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Authenticating new connection
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: worker connection is 0x2463660
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Emitting conversation-started signal
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Beginning initialization
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Conversation started
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm seat=seat0
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: authenticating user gdm
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state AUTHENTICATED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state AUTHORIZED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state ACCREDITED
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: type wayland, program? yes, seat seat0
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: session display mode set to new-vt
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=wayland'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: saving account details for user gdm
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=7'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state SESSION_OPENED
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-opened' signal
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter session opened
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: session id: c8
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: type wayland, program? yes, seat seat0
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: 'gnome.desktop' registers self
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: type wayland, program? yes, seat seat0
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DCONF_PROFILE=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_SUPPORTED_SESSION_TYPES=wayland:x11'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GIO_USE_VFS=local'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GVFS_REMOTE_VOLUME_MONITOR_IGNORE=1'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_DATA_DIRS=/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/share/gdm/greeter:/nix/store/p2biqjr1dcw2kcvds2x67wxyzkpav6wc-desktops/share/'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_SEAT_ID=seat0'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'RUNNING_UNDER_GDM=true'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_VERSION=41.0'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GNOME_SHELL_SESSION_MODE=gdm'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/fakz4230i5jn8k1jglzpnk8nk0fljgvg-gnome-session-40.1.1/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/bin:/nix/store/fakz4230i5jn8k1jglzpnk8nk0fljgvg-gnome-session-40.1.1/sbin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/sbin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/sbin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/sbin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/sbin:/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/sbin'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GVFS_DISABLE_FUSE=1'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: start program: /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-wayland-session "/nix/store/wf3ybaf1s70dd37f2d89dylgq4j6fi2m-dbus-1.12.20/bin/dbus-run-session --dbus-daemon=/nix/store/wf3ybaf1s70dd37f2d89dylgq4j6fi2m-dbus-1.12.20/bin/dbus-daemon -- gnome-session --autostart /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/share/gdm/greeter/autostart --debug"
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: opening session for program '/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-wayland-session'
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: jumping to VT 7
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: VT mode did not need to be fixed
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: received VT change event
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT changed from 2 to 7
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT of login window is 7
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT not switched from login window
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: creating new display on seat0 because of VT change
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: System supports graphics
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: Getting session type (prefers wayland, falling back: no)
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: New displays on seat0 will use wayland
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: wayland login display for seat seat0 requested
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display already created
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: session opened creating reply...
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state SESSION_STARTED
Jan 03 18:01:06 astronaut gdm-launch-environment][5026]: Gdm: GdmSession worker: watching pid 5095
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-started' signal with pid '5095'
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter started
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmManager: trying to register new display
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmCommon: Found session c8 for PID 5095, using
Jan 03 18:01:06 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 2
Jan 03 18:01:07 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: child (pid:5095) done (status:0)
Jan 03 18:01:07 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: uninitializing PAM
Jan 03 18:01:07 astronaut gdm-launch-environment][5026]: Gdm: GdmSessionWorker: state NONE
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-exited' signal with exit code '0'
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: stopping conversation gdm-launch-environment
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Stopping job pid:5026
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process 5026
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter exited: 0
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: initiating display self-destruct
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Session never registered, failing
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Disposing session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:07 astronaut gdm-launch-environment][5026]: GLib-GObject: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 5
Jan 03 18:01:07 astronaut gdm-launch-environment][5026]: Gdm: Worker finished
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: System supports graphics
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: Getting session type (prefers wayland, falling back: yes)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: New displays on seat0 will use x11 fallback
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: x11 login display for seat seat0 requested
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: Adding display on seat seat0
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: id: (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: session class: greeter
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: initial: no
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: allow timed login: yes
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: local: yes
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: supported session types: (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: session type: x11
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: supported session types: x11
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: seat0
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: initial: yes
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/38155072 to store
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Managing display: /org/gnome/DisplayManager/Displays/38155072
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Preparing display: /org/gnome/DisplayManager/Displays/38155072
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Checking kernel command buffer initrd=\efi\nixos\in0r6m3ny293cvj6c3lyl37qbn99vhcs-initrd-linux-5.15.11-initrd.efi init=/nix/store/h63yvygdil2ahasnb7ldy1cxq42q9sqk-nixos-system-astronaut-22.05.20211231.59bfda7/init intel_iommu=on iommu=pt pcie_acs_override=downstream,multifunction vfio-pci.ids=10de:1e84,10de:10f8,10de:1ad8,10de:1ad9 loglevel=4 nvidia-drm.modeset=1
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Failed to read kernel commandline: Could not match gnome.initial-setup= in kernel cmdline
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: doing initial setup? no
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: prepare display
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Got automatic login details for display: 0
Jan 03 18:01:07 astronaut gdm[5018]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for worker for session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-20ghdy3X
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x2489260)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-WEWfmr3m
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Created user session for user 132 on display /org/gnome/DisplayManager/Displays/38155072 (seat seat0)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Running greeter
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Creating greeter for (null) (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLaunchEnvironment: Starting...
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLaunchEnvironment: Setting up run time dir /var/run/gdm/greeter
Jan 03 18:01:07 astronaut gdm[5018]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for worker for session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-BKO5Lbkl
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x2489390)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-Owf786u6
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: (null)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: starting conversation gdm-launch-environment for session (0x2489390)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Starting worker...
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-launch-environment] /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-session-worker
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 5131
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: setting session to type 'x11'
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 1
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: child (pid:5026) done (status:0)
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Worker job exited: 0
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Emitting conversation-stopped signal
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLaunchEnvironment: conversation stopped
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process -5095
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter stopped
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: initiating display self-destruct
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Session never registered, failing
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Disposing session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplayStore: Unreffing display: 0x2463240
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Disposing display
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process -5095
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Finalizing display: /org/gnome/DisplayManager/Displays/38154816
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: Enabling debugging
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-BKO5Lbkl
Jan 03 18:01:07 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463760
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from worker
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Authenticating new connection
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: worker connection is 0x2463760
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Emitting conversation-started signal
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Beginning initialization
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Conversation started
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-launch-environment username=gdm seat=seat0
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_CLASS=greeter'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: authenticating user gdm
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state AUTHENTICATED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state AUTHORIZED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state ACCREDITED
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: type x11, program? yes, seat seat0
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: session display mode set to new-vt
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SESSION_TYPE=x11'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to ACCOUNT_DETAILS_SAVED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: saving account details for user gdm
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to SESSION_OPENED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_VTNR=7'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state SESSION_OPENED
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-opened' signal
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter session opened
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: session id: c9
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations except for gdm-launch-environment
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: type x11, program? yes, seat seat0
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: 'gnome.desktop' registers self
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: type x11, program? yes, seat seat0
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'DCONF_PROFILE=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_SUPPORTED_SESSION_TYPES=x11'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GIO_USE_VFS=local'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/nologin'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GVFS_REMOTE_VOLUME_MONITOR_IGNORE=1'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/run/gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_DATA_DIRS=/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/share/gdm/greeter:/nix/store/p2biqjr1dcw2kcvds2x67wxyzkpav6wc-desktops/share/'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LANG=en_US.UTF-8'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_SEAT_ID=seat0'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'RUNNING_UNDER_GDM=true'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/run/gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_VERSION=41.0'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_CURRENT_DESKTOP=GNOME-Greeter:GNOME'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GNOME_SHELL_SESSION_MODE=gdm'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_LANG=en_US.UTF-8'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/fakz4230i5jn8k1jglzpnk8nk0fljgvg-gnome-session-40.1.1/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/bin:/nix/store/fakz4230i5jn8k1jglzpnk8nk0fljgvg-gnome-session-40.1.1/sbin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/sbin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/sbin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/sbin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/sbin:/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/sbin'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GVFS_DISABLE_FUSE=1'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: start program: /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-x-session "/nix/store/wf3ybaf1s70dd37f2d89dylgq4j6fi2m-dbus-1.12.20/bin/dbus-run-session --dbus-daemon=/nix/store/wf3ybaf1s70dd37f2d89dylgq4j6fi2m-dbus-1.12.20/bin/dbus-daemon -- gnome-session --autostart /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/share/gdm/greeter/autostart --debug"
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: attempting to change state to SESSION_STARTED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: opening session for program '/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-x-session'
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: jumping to VT 7
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: first setting graphics mode to prevent flicker
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: VT mode did need to be fixed
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: session opened creating reply...
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSessionWorker: state SESSION_STARTED
Jan 03 18:01:07 astronaut gdm-launch-environment][5131]: Gdm: GdmSession worker: watching pid 5134
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-started' signal with pid '5134'
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmDisplay: Greeter started
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmManager: trying to register new display
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5134, using
Jan 03 18:01:07 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 2
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5164, using
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmManager: trying to register new session on display 0x2463340
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmDisplay: session registered: yes
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: session registered on display, looking for any background displays to kill
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmManager: trying to open new session
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5164, using
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmSession: Considering session (null) for username (null)
Jan 03 18:01:10 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463860
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from outside
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 connected
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmDisplay: Got timed login details for display: 0
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmManager: trying to open new session
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5164, using
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmSession: Considering session (null) for username (null)
Jan 03 18:01:10 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463960
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from outside
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 connected
Jan 03 18:01:10 astronaut gdm[5018]: Gdm: GdmDisplay: Got timed login details for display: 0
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: starting conversation gdm-password for session (0x2489260)
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Starting worker...
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-password] /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-session-worker
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 5405
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: Enabling debugging
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-20ghdy3X
Jan 03 18:01:12 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463a60
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from worker
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: Authenticating new connection
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: worker connection is 0x2463a60
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: Emitting conversation-started signal
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmManager: session conversation started for service gdm-password on session
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmManager: ignoring session conversation since its not automatic login conversation
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: Beginning initialization
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:12 astronaut gdm[5018]: Gdm: GdmSession: Conversation started
Jan 03 18:01:12 astronaut gdm-password][5405]: accountsservice: ActUserManager: Seat still actively loading, so not setting loaded property
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-password username=(null) seat=seat0
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
Jan 03 18:01:12 astronaut gdm-password][5405]: accountsservice: Failed to identify the current session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files
Jan 03 18:01:12 astronaut gdm-password][5405]: accountsservice: ActUserManager: seat unloaded, so trying to set loaded property
Jan 03 18:01:12 astronaut gdm-password][5405]: accountsservice: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: authenticating user (null)
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: 1 new messages received from PAM
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: username is '<unset>'
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: old-username='<unset>' new-username='<unset>'
Jan 03 18:01:12 astronaut gdm-password][5405]: Gdm: GdmSessionWorker: received pam message of type 2 with payload 'Username:'
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmManager: Session was cancelled
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Stopping job pid:5405
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process 5405
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Waiting on process 5405
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmCommon: process (pid:5405) done (status:0)
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: SessionWorkerJob died
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmManager: trying to open new session
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5164, using
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSession: Considering session (null) for username (null)
Jan 03 18:01:13 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463b60
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from outside
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 connected
Jan 03 18:01:13 astronaut gdm[5018]: Gdm: GdmDisplay: Got timed login details for display: 0
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmManager: trying to open reauthentication channel for user wyndon
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmCommon: Found session c9 for PID 5164, using
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmManager: looking for login screen session for user wyndon on seat seat0
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmManager: no matching sessions found
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: starting conversation gdm-password for session (0x2489260)
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Starting worker...
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Running session_worker_job process: gdm-session-worker [pam/gdm-password] /nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/libexec/gdm-session-worker
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: : SessionWorkerJob on pid 5410
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: Enabling debugging
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: connecting to address: unix:abstract=/tmp/dbus-20ghdy3X
Jan 03 18:01:14 astronaut gdm[5018]: GdmDBusServer: new connection 0x2463c60
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Handling new connection from worker
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Authenticating new connection
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: worker connection is 0x2463c60
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Emitting conversation-started signal
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmManager: session conversation started for service gdm-password on session
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmManager: ignoring session conversation since its not automatic login conversation
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Set up service gdm-password for username wyndon on session (0x2489260)
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: selecting user 'wyndon' for session '(null)' (0x2489260)
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Beginning initialization
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:14 astronaut gdm[5018]: Gdm: GdmSession: Conversation started
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: trying to track new user with username wyndon
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: finding user 'wyndon' state 1
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: waiting for user manager to load before finding user 'wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: Seat still actively loading, so not setting loaded property
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: Failed to identify the current session: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ConsoleKit was not provided by any .service files
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: seat unloaded, so trying to set loaded property
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: Seat wouldn't load, so giving up on it and setting loaded property
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: user manager now loaded, proceeding with fetch user request for user 'wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: finding user 'wyndon' state 2
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: Looking for user 'wyndon' in accounts service
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: Found object path of user 'wyndon': /org/freedesktop/Accounts/User1000
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: finding user 'wyndon' state 3
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: user 'wyndon' fetched
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: user wyndon is now loaded
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: user wyndon was not yet known, adding it
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: tracking user 'wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: not yet loaded, so not emitting user-added signal
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: no pending users, trying to set loaded property
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: already loaded, so not setting loaded property
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: queuing setup for user: wyndon (null)
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: finished handling request for user 'wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: accountsservice: ActUserManager: unrefing manager owned by fetch user request
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: attempting to change state to SETUP_COMPLETE
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: initializing PAM; service=gdm-password username=wyndon seat=seat0
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'XDG_SEAT=seat0'
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: state SETUP_COMPLETE
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: attempting to change state to AUTHENTICATED
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: authenticating user wyndon
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: 1 new messages received from PAM
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: username is 'wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: old-username='wyndon' new-username='wyndon'
Jan 03 18:01:14 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: received pam message of type 1 with payload 'Password: '
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: trying to get updated username
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: PAM conversation returning 0: Success
Jan 03 18:01:17 astronaut gdm-password][5410]: gkr-pam: unable to locate daemon control file
Jan 03 18:01:17 astronaut gdm-password][5410]: gkr-pam: stashed password to try later in open session
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: state AUTHENTICATED
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: trying to get updated username
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: username is 'wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: old-username='wyndon' new-username='wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: attempting to change state to AUTHORIZED
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: determining if authenticated user (password required:0) is authorized to session
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: state AUTHORIZED
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: attempting to change state to ACCREDITED
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: forwarding GDM_X_SERVER_EXTRA_ARGS= -config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'GDM_X_SERVER_EXTRA_ARGS=-config /nix/store/v6wkdl6pmbaan2vm6djaa4y4w7a6n7qi-xserver.conf -xkbdir /nix/store/sfdinrfqpfv9rzcilgwl390zxy0cilhc-xkeyboard-config-2.33/etc/X11/xkb -logfile /dev/null -nolisten tcp'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'LOGNAME=wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USER=wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'USERNAME=wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'HOME=/home/wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PWD=/home/wyndon'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'SHELL=/run/current-system/sw/bin/zsh'
Jan 03 18:01:17 astronaut gdm-password][5410]: Gdm: GdmSessionWorker: Set PAM environment variable: 'PATH=/nix/store/7zjqcjg0hhwnykq7wvdr7ln46brbf83q-gdm-41.0/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: type (null), program? no, seat seat0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-opened' signal
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: Will start session when ready
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: start or jump to session
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Ignoring session (null) as requested
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: no matching sessions found
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: migrated: 0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: type (null), program? no, seat seat0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: session has its display server, reusing our server for another login screen
Jan 03 18:01:17 astronaut gdm[5018]: GLib: setenv()/putenv() are not thread-safe and should not be used after threads are created
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for worker for session
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for workers listening on unix:abstract=/tmp/dbus-XOfba9jf
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Creating D-Bus server for greeters and such for session (null) (0x24894c0)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: D-Bus server for greeters listening on unix:abstract=/tmp/dbus-RM6O3VoC
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: (null)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Created user session for user 132 on display /org/gnome/DisplayManager/Displays/38155072 (seat seat0)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: id: (null)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: (null)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: session class: greeter
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: initial: no
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: allow timed login: yes
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: local: yes
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: supported session types: (null)
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: session class: user
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: seat id: seat0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplay: session id: 6
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmDisplayStore: Adding display /org/gnome/DisplayManager/Displays/38155328 to store
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations except for gdm-password
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: type (null), program? no, seat seat0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: 'gnome.desktop' registers self
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: checking if file 'gnome.desktop' is wayland session: no
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting session command for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: getting desktop names for file 'gnome.desktop'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: type (null), program? no, seat seat0
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: received VT change event
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT changed from 7 to 3
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT of login window is 7
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: VT switched from login window
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: killing login window once its unused
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 3
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: active VT is not initial VT, so ignoring
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmSession: Emitting 'session-started' signal with pid '5414'
Jan 03 18:01:17 astronaut gdm[5018]: Gdm: GdmManager: session started 5414
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmManager: trying to register new display
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmCommon: Found session 6 for PID 5414, using
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmSession: Setting display device: tty3
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_user wyndon
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: Writing login record
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_type USER_PROCESS
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_tv time 1641229278
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_pid 5414
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_host :1
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: using ut_line :1
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: Writing wtmp session record to /var/log/wtmp
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: Adding or updating utmp record for login
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 2
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmSession: external connection closed
Jan 03 18:01:18 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 disconnected
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: Finding a graphical session for user 1000
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: Considering session '6'
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: Considering session '2'
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: Session '2' is not a graphical session (type: 'tty')
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmManager: trying to register new session on display 0x2463440
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmDisplay: session registered: yes
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: session registered on display, looking for any background displays to kill
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: finish background display
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process -5134
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Stopping job pid:5131
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process 5131
Jan 03 18:01:23 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: Waiting on process 5131
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmCommon: process (pid:5131) done (status:0)
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSessionWorkerJob: SessionWorkerJob died
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Disposing session
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmCommon: sending signal 15 to process -5134
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: Child process -5134 was already dead.
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Disposing session
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Closing session
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: Stopping all conversations
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 0
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmLocalDisplayFactory: display status changed: 4
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmDisplay: finish display
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: external connection closed
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 disconnected
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmSession: external connection closed
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmManager: client with pid 5164 disconnected
Jan 03 18:01:24 astronaut gdm[5018]: Gdm: GdmDisplayStore: Unreffing display: 0x2463340
```
