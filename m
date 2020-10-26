From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Mon, 26 Oct 2020 23:22:56 +0000
Message-ID: <100057.c716878078@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-716878078
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hameerabbasi Checked with the suggested patch,still not working,got in `.local/share/sddm/wayland-session.log `;
```
dbus-daemon[16640]: [session uid=1001 pid=16640] Activating service name='org.freedesktop.systemd1' requested by ':1.0' (uid=1001 pid=16644 comm="/nix/store/90n7mvl7n0zl98wx0jjx2syfma34xhka-dbus-1" label="kernel")
dbus-daemon[16640]: [session uid=1001 pid=16640] Activated service 'org.freedesktop.systemd1' failed: Process org.freedesktop.systemd1 exited with status 1
dbus-update-activation-environment: warning: error sending to systemd: org.freedesktop.DBus.Error.Spawn.ChildExited: Process org.freedesktop.systemd1 exited with status 1
qt.qpa.plugin: Could not load the Qt platform plugin "wayland-org.kde.kwin.qpa" in "" even though it was found.
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: wayland-org.kde.kwin.qpa, wayland-egl, wayland, wayland-xcomposite-egl, wayland-xcomposite-glx, eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.

"/nix/store/bkdyka5fa5f707a6hvx8l6v2s37wvwvd-kwin-5.18.5-bin/bin/kwin_wayland" ("--xwayland", "--libinput", "--exit-with-session=/nix/store/2vqimab57z8f8cpbzkax9cwnb1rl997j-plasma-workspace-5.18.5/libexec/startplasma-waylandsession") exited with code 6
startplasmacompositor: Shutting down...
startplasmacompositor: Done.
```
