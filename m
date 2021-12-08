From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm fails to start after last update
Date: Wed, 08 Dec 2021 06:25:37 +0000
Message-ID: <149537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149537
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
gdm fails to start and shows a generic error message

### Steps To Reproduce
1. Update to TOT
2. Restart

### Expected behavior
gdm works

### Additional context
From logs:

```
gdm[1366]: Gdm: GdmDisplay: Session never registered, failing
gdm-launch-environment][1408]: GLib-GObject: g_object_unref: assertion 'G_IS_OBJECT (object)' failed
gdm[1366]: Gdm: Child process -1462 was already dead.
gdm[1366]: Gdm: GdmDisplay: Session never registered, failing
gdm[1366]: Gdm: Child process -1462 was already dead.
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: X.Org X Server 1.20.13
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: X Protocol Version 11, Revision 0
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: Build Operating System: Nix
(...)
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (EE) libinput: TPPS/2 Elan TrackPoint: Failed to set scroll to twofinger
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (**) Option "AccelerationScheme" "none"
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (**) TPPS/2 Elan TrackPoint: (accel) selected scheme none/0
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (**) TPPS/2 Elan TrackPoint: (accel) acceleration factor: 2.000
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (**) TPPS/2 Elan TrackPoint: (accel) acceleration threshold: 4
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (II) event12 - TPPS/2 Elan TrackPoint: is tagged by udev as: Mouse Pointingstick
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (II) event12 - TPPS/2 Elan TrackPoint: device is a pointer
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (EE) libinput: TPPS/2 Elan TrackPoint: Failed to set scroll to twofinger
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (II) config/udev: Adding input device TPPS/2 Elan TrackPoint (/dev/input/mouse1)
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (II) No input driver specified, ignoring this device.
/nix/store/8c92zvlflv5gka582d5svbmbvmyww03q-gdm-41.0/libexec/gdm-x-session[1587]: (II) This device may have been added with another device file.
```

### Notify maintainers
@hedning @jtojnar @dasj19 @maxeaubrey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.3-zen1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-22.05pre336298.bc5d68306b4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149537
