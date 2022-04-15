From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Properly shut down the system
Date: Fri, 15 Apr 2022 10:26:05 +0000
Message-ID: <168774.c1100024427@nixpkgs.nixlore.dev>
In-Reply-To: <168774@nixpkgs.nixlore.dev>
References: <168774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168774#issuecomment-1100024427
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
machine # [   17.698724] systemd[1]: Stopped target Preparation for Local File Systems.
machine # [   17.700398] systemd[1]: Stopped target Swaps.
machine # [   17.701729] systemd[1]: Reached target Unmount All Filesystems.
machine # [   17.703270] systemd[1]: systemd-remount-fs.service: Deactivated successfully.
machine # [   17.704982] systemd[1]: Stopped Remount Root and Kernel File Systems.
machine # [   17.706716] systemd[1]: systemd-tmpfiles-setup-dev.service: Deactivated successfully.
machine # [   17.709276] systemd[1]: Stopped Create Static Device Nodes in /dev.
machine # [   17.711118] systemd[1]: Reached target System Shutdown.
machine # [   17.712925] systemd[1]: Reached target Late Shutdown Services.
machine # [   17.714501] systemd[1]: systemd-poweroff.service: Deactivated successfully.
machine # [   17.716251] systemd[1]: Finished System Power Off.
machine # [   17.717788] systemd[1]: Reached target System Power Off.
machine # [   17.719280] systemd[1]: Shutting down.
machine # [   17.929562] systemd-shutdown[1]: Syncing filesystems and block devices.
machine # [   17.932599] systemd-shutdown[1]: Sending SIGTERM to remaining processes...
machine # [   17.935581] systemd-journald[320]: Received SIGTERM from PID 1 (systemd-shutdow).
machine # [   17.952566] systemd-shutdown[1]: Sending SIGKILL to remaining processes...
machine # [   17.954643] systemd-shutdown[1]: Unmounting file systems.
machine # [   17.955944] [842]: Remounting '/nix/store' read-only with options 'lowerdir=/sysroot/nix/.ro-store,upperdir=/sysroot/nix/.rw-store/store,workdir=/sysroot/nix/.rw-store/work'.
machine # [   17.962499] [843]: Remounting '/nix/store' read-only with options 'lowerdir=/sysroot/nix/.ro-store,upperdir=/sysroot/nix/.rw-store/store,workdir=/sysroot/nix/.rw-store/work'.
machine # [   17.965021] [844]: Remounting '/' read-only with options 'n/a'.
machine # [   17.966606] EXT4-fs (vda): re-mounted. Opts: (null). Quota mode: none.
machine # [   17.967840] systemd-shutdown[1]: All filesystems unmounted.
machine # [   17.968655] systemd-shutdown[1]: Deactivating swaps.
machine # [   17.969422] systemd-shutdown[1]: All swaps deactivated.
machine # [   17.970296] systemd-shutdown[1]: Detaching loop devices.
machine # [   17.971894] systemd-shutdown[1]: All loop devices detached.
machine # [   17.972646] systemd-shutdown[1]: Stopping MD devices.
machine # [   17.973489] systemd-shutdown[1]: All MD devices stopped.
machine # [   17.974275] systemd-shutdown[1]: Detaching DM devices.
machine # [   17.975030] systemd-shutdown[1]: All DM devices detached.
machine # [   17.975911] systemd-shutdown[1]: All filesystems, swaps, loop devices, MD devices and DM devices detached.
machine # [   18.008110] systemd-shutdown[1]: Syncing filesystems and block devices.
machine # [   18.009323] systemd-shutdown[1]: Powering off.
machine # [   18.010027] kvm: exiting hardware virtualization
machine # [   18.011076] ACPI: PM: Preparing to enter system sleep state S5
machine # [   18.011886] reboot: Power down
```
