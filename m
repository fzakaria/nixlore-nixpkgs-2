From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cups crashing
Date: Wed, 16 Dec 2020 09:10:43 +0000
Message-ID: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Dec 16 09:59:28 nixos cupsd[18278]: [Notifier] PrinterStateChanged
Dec 16 09:59:28 nixos systemd-coredump[18447]: [🡕] Process 18378 (.imagetoraster-) of user 36 dumped core.
Dec 16 09:59:28 nixos cupsd[18278]: Printer is ready to print

Dec 16 09:59:28 nixos cupsd[18278]: cupsdSetBusyState: newbusy="Printing jobs and dirty files", busy="Printing jobs and dirty files"
Dec 16 09:59:28 nixos cupsd[18278]: Job stopped due to filter errors; please consult the syslog file for details.
Dec 16 09:59:28 nixos cupsd[18278]: cupsdMarkDirty(---J-)

Dec 16 10:02:31 nixos systemd[1]: cups.service: Main process exited, code=dumped, status=6/ABRT
Dec 16 10:02:31 nixos systemd[1]: cups.service: Failed with result 'core-dump'.
Dec 16 10:02:31 nixos systemd[1]: cups.service: Consumed 2.919s CPU time, received 677.2K IP traffic, sent 31.7M IP traffic.
Dec 16 10:02:31 nixos systemd-coredump[19278]: [🡕] Process 18278 (cupsd) of user 0 dumped core.
```

CUPS crashing on nixos-unstable channel.

It used to work week or two ago.

Is it possible to pin just cups in my configuration.nix to stable channel version?

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107011
