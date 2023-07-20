From: "julius-boettger" <julius-boettger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: circadian
Date: Thu, 20 Jul 2023 09:02:21 +0000
Message-ID: <244465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244465
X-GitHub-Login: julius-boettger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description** (extracted from the official GitHub ReadMe)

Circadian is a background daemon/service for triggering suspend/sleep/hibernate automatically when a computer is idle.
It is primarily for stationary devices with permanent power (i.e. desktops, servers, media centers).

Circadian uses a suite of 'idle heuristics' to determine when a system is idle.  These include:
 * User activity in X11 (keyboard, mouse, full-screen playback)
 * User activity in terminals (typing in PTY/SSH session)
 * Open SSH connections
 * Open SMB/Samba connections
 * Open NFS connections
 * Active audio playback
 * CPU usage below specified threshold
 * Blacklisted processes

When all of its heuristics determine that your system has been idle for long enough, Circadian will execute a command.  This is typically a simple power suspend, but it can be configured to any desired action.

Circadian can also schedule an automatic daily wakeup.  Simply set a wake time in its configuration file and it will wake up once every day at that time (if not already awake).  This allows an easy way to keep a machine updated and backed up, even if it is seldom used.

It can also execute a command when it detects that the system has woken up from sleep, regardless of why it woke up.

Circadian exists because modern Linux distros already support suspend-on-idle, but it is apparently a very buggy and unreliable domain.  After you've followed your distro's advice of poking a handful of conf files, tweaking a few XML hierarchies, writing a few scripts, wafting the smoke of burning sage across your keyboard, suspending gem stones from your machine, and whatever else may be recommended... perhaps try Circadian.

**Metadata**

* homepage URL: https://github.com/mrmekon/circadian
* source URL: https://github.com/mrmekon/circadian
* license: GNU GPL v3.0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244465
